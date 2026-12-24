import 'dart:io';

import 'package:country/country.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tm/advanced_routing_rules.dart';
import 'package:tm/custom_routing_rules.dart' show parseCidr;
import 'package:tm/fetch_result_provider.dart';
import 'package:tm/protos/vx/common/geo/geo.pb.dart';
import 'package:tm/protos/vx/router/router.pb.dart';
import 'package:umivpn/features/routing/ui/installed_apps_screens.dart';
import 'package:umivpn/features/routing/ui/rule_handler_picker.dart';
import 'package:umivpn/l10n/app_localizations.dart';

/// Opens the editor for a routing rule. Returns the edited rule, or null if
/// the user went back.
Future<RuleConfig?> showRouteRuleEditor(
  BuildContext context, {
  RuleConfig? rule,
}) {
  return Navigator.of(context).push<RuleConfig>(
    CupertinoPageRoute(builder: (_) => _RouteRuleEditorPage(rule: rule)),
  );
}

class _RouteRuleEditorPage extends StatefulWidget {
  const _RouteRuleEditorPage({this.rule});
  final RuleConfig? rule;

  @override
  State<_RouteRuleEditorPage> createState() => _RouteRuleEditorPageState();
}

class _RouteRuleEditorPageState extends State<_RouteRuleEditorPage> {
  final _formKey = GlobalKey<RouteRuleFormState>();

  void _save() {
    final rule = _formKey.currentState?.formData;
    if (rule != null) {
      Navigator.of(context).pop(rule);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.rule == null ? l10n.addRule : l10n.editRule),
        actions: [
          TextButton(onPressed: _save, child: Text(l10n.save)),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              child: RouteRuleForm(key: _formKey, rule: widget.rule),
            ),
          ),
        ),
      ),
    );
  }
}

/// iOS cannot tell which app owns a connection.
bool get appRulesSupported => !Platform.isIOS;

/// Edits a user rule: an optional name, where traffic goes (proxy, direct or
/// a node) and the domains, IPs or apps it matches. One rule matches a single
/// kind.
class RouteRuleForm extends StatefulWidget {
  const RouteRuleForm({super.key, this.rule});
  final RuleConfig? rule;

  @override
  State<RouteRuleForm> createState() => RouteRuleFormState();
}

class RouteRuleFormState extends State<RouteRuleForm> {
  final _nameController = TextEditingController();
  AdvancedRuleOutbound _outbound = AdvancedRuleOutbound.proxy;
  String _handlerTag = '';
  String? _handlerError;
  AdvancedRuleMatch _match = AdvancedRuleMatch.domain;
  String? _entriesError;

  final List<Domain> _domains = [];
  final List<String> _cidrs = [];
  final List<AppId> _apps = [];

  final _domainController = TextEditingController();
  Domain_Type _domainType = Domain_Type.RootDomain;
  final _ipController = TextEditingController();
  String? _ipError;
  final _appController = TextEditingController();
  AppId_Type _appType = Platform.isAndroid
      ? AppId_Type.Exact
      : AppId_Type.Keyword;

  @override
  void initState() {
    super.initState();
    final rule = widget.rule;
    if (rule == null) {
      return;
    }
    _nameController.text = rule.ruleName;
    _outbound = AdvancedRuleOutbound.of(rule);
    _handlerTag = advancedRuleHandlerTag(rule);
    _match = AdvancedRuleMatch.of(rule) ?? AdvancedRuleMatch.domain;
    for (final c in rule.conditions) {
      _domains.addAll(
        c.geoDomains.map((d) => Domain(type: d.type, value: d.value)),
      );
      _cidrs.addAll(c.dstCidrs);
      _apps.addAll(c.appIds.map((a) => AppId(type: a.type, value: a.value)));
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _domainController.dispose();
    _ipController.dispose();
    _appController.dispose();
    super.dispose();
  }

  /// The edited rule, or null if the form is invalid. Only entries of the
  /// selected kind are kept.
  RuleConfig? get formData {
    final l10n = AppLocalizations.of(context)!;
    // Text typed into the input but not yet added still counts.
    final pendingValid = _flushPending(l10n);
    final empty = switch (_match) {
      AdvancedRuleMatch.domain => _domains.isEmpty,
      AdvancedRuleMatch.ip => _cidrs.isEmpty,
      AdvancedRuleMatch.app => _apps.isEmpty,
    };
    final missingHandler =
        _outbound == AdvancedRuleOutbound.handler && _handlerTag.isEmpty;
    setState(() {
      _entriesError = empty ? l10n.ruleEntriesRequired : null;
      _handlerError = missingHandler ? l10n.chooseNode : null;
    });
    if (!pendingValid || empty || missingHandler) {
      return null;
    }
    return newAdvancedRule(
      name: _nameController.text.trim(),
      outbound: _outbound,
      handlerTag: _handlerTag,
      domains: _match == AdvancedRuleMatch.domain ? _domains : const [],
      cidrs: _match == AdvancedRuleMatch.ip ? _cidrs : const [],
      apps: _match == AdvancedRuleMatch.app ? _apps : const [],
    );
  }

  bool _flushPending(AppLocalizations l10n) {
    switch (_match) {
      case AdvancedRuleMatch.domain:
        if (_domainController.text.trim().isNotEmpty) {
          _addDomains(_domainController.text);
        }
        return true;
      case AdvancedRuleMatch.ip:
        if (_ipController.text.trim().isNotEmpty) {
          return _addIps(_ipController.text, l10n);
        }
        return true;
      case AdvancedRuleMatch.app:
        if (_appController.text.trim().isNotEmpty) {
          _addApps(_appController.text);
        }
        return true;
    }
  }

  void _update(VoidCallback fn) {
    setState(() {
      fn();
      _entriesError = null;
    });
  }

  void _addDomains(String text) {
    for (final v in _splitEntries(text)) {
      if (!_domains.any((d) => d.type == _domainType && d.value == v)) {
        _domains.add(Domain(type: _domainType, value: v));
      }
    }
    _domainController.clear();
  }

  /// Adds valid entries and keeps invalid ones in the input. Returns false if
  /// any entry is invalid.
  bool _addIps(String text, AppLocalizations l10n) {
    final invalid = <String>[];
    for (final v in _splitEntries(text)) {
      final cidr = _normalizeCidr(v);
      if (cidr == null) {
        invalid.add(v);
      } else if (!_cidrs.contains(cidr)) {
        _cidrs.add(cidr);
      }
    }
    _ipController.text = invalid.join(' ');
    _ipError = invalid.isEmpty ? null : l10n.invalidCidr;
    return invalid.isEmpty;
  }

  void _addApps(String text, {AppId_Type? type}) {
    final t = type ?? _appType;
    for (final v in _splitEntries(text, allowSpaces: true)) {
      if (!_apps.any((a) => a.type == t && a.value == v)) {
        _apps.add(AppId(type: t, value: v));
      }
    }
    if (type == null) {
      _appController.clear();
    }
  }

  Future<void> _pickHandler() async {
    final tag = await showRuleHandlerPicker(context, selected: _handlerTag);
    if (tag != null && mounted) {
      setState(() {
        _handlerTag = tag;
        _handlerError = null;
      });
    }
  }

  Future<void> _pickInstalledApps() async {
    if (Platform.isAndroid) {
      await Navigator.of(context).push(
        CupertinoPageRoute(
          builder: (_) => AndroidInstalledAppsScreen(
            initiallySelectedPackageNames: _apps
                .where((e) => e.type == AppId_Type.Exact)
                .map((e) => e.value)
                .toSet(),
            onSave: (values) => _update(
              () => _addApps(
                values.map((e) => e.packageName).join('\n'),
                type: AppId_Type.Exact,
              ),
            ),
          ),
        ),
      );
    } else {
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => DesktopInstalledAppsScreen(
            onSave: (values) => _update(
              () => _addApps(values.join('\n'), type: AppId_Type.Exact),
            ),
          ),
        ),
      );
    }
  }

  Future<void> _pickFile() async {
    final picked = await FilePicker.platform.pickFiles(
      type: Platform.isWindows ? FileType.custom : FileType.any,
      allowedExtensions: Platform.isWindows ? ['exe'] : null,
    );
    final path = picked?.files.first.path;
    if (path == null || path.isEmpty) {
      return;
    }
    _update(
      () => _addApps(
        path,
        type: Platform.isMacOS ? AppId_Type.Prefix : AppId_Type.Exact,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final handlerAllowed = canRouteToHandler(context);
    final hintStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _nameController,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: l10n.ruleNameLabel,
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        Text(l10n.routeTo, style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        SegmentedButton<AdvancedRuleOutbound>(
          segments: [
            ButtonSegment(
              value: AdvancedRuleOutbound.proxy,
              label: Text(l10n.proxy),
            ),
            ButtonSegment(
              value: AdvancedRuleOutbound.direct,
              label: Text(l10n.direct),
            ),
            ButtonSegment(
              value: AdvancedRuleOutbound.handler,
              label: Text(l10n.node),
              // keep an existing node rule selectable
              enabled:
                  handlerAllowed || _outbound == AdvancedRuleOutbound.handler,
            ),
          ],
          selected: {_outbound},
          onSelectionChanged: (v) {
            setState(() => _outbound = v.first);
            if (v.first == AdvancedRuleOutbound.handler &&
                _handlerTag.isEmpty) {
              _pickHandler();
            }
          },
        ),
        if (!handlerAllowed)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(l10n.ruleNodeRequiresPlan, style: hintStyle),
          ),
        if (_outbound == AdvancedRuleOutbound.handler)
          _buildHandlerTile(l10n, theme),
        const SizedBox(height: 20),
        Text(l10n.matchBy, style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        SegmentedButton<AdvancedRuleMatch>(
          segments: [
            ButtonSegment(
              value: AdvancedRuleMatch.domain,
              label: Text(l10n.domain),
            ),
            const ButtonSegment(value: AdvancedRuleMatch.ip, label: Text('IP')),
            if (appRulesSupported)
              ButtonSegment(
                value: AdvancedRuleMatch.app,
                label: Text(l10n.app),
              ),
          ],
          selected: {_match},
          onSelectionChanged: (v) => setState(() {
            _match = v.first;
            _entriesError = null;
          }),
        ),
        const SizedBox(height: 16),
        ...switch (_match) {
          AdvancedRuleMatch.domain => _buildDomains(l10n),
          AdvancedRuleMatch.ip => _buildIps(l10n),
          AdvancedRuleMatch.app => _buildApps(l10n),
        },
        if (_entriesError != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              _entriesError!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildHandlerTile(AppLocalizations l10n, ThemeData theme) {
    final fetchResult = context.watch<FetchResultProvider>().fetchResult;
    final option = _handlerTag.isEmpty
        ? null
        : resolveRuleHandlerOption(context, fetchResult, _handlerTag);
    final unavailable = _handlerTag.isNotEmpty && option == null;
    final error =
        _handlerError ?? (unavailable ? l10n.ruleNodeUnavailable : null);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Card(
        margin: EdgeInsets.zero,
        child: ListTile(
          leading: option == null || option.country.isEmpty
              ? const Icon(Icons.hub_outlined)
              : getCountryIcon(option.country, height: 28, width: 28),
          title: Text(option?.title ?? l10n.chooseNode),
          subtitle: error != null
              ? Text(error, style: TextStyle(color: theme.colorScheme.error))
              : option?.subtitle == null
              ? null
              : Text(option!.subtitle!),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: _pickHandler,
        ),
      ),
    );
  }

  List<Widget> _buildDomains(AppLocalizations l10n) => [
    _EntryChips(
      labels: _domains
          .map((e) => '${domainTypeLabel(l10n, e.type)}: ${e.value}')
          .toList(),
      onDeleted: (i) => _update(() => _domains.removeAt(i)),
    ),
    _EntryInput(
      controller: _domainController,
      label: l10n.domain,
      hint: 'example.com',
      onSubmit: () => _update(() => _addDomains(_domainController.text)),
      typeSelector: _TypeDropdown<Domain_Type>(
        value: _domainType,
        items:
            [
                  Domain_Type.RootDomain,
                  Domain_Type.Full,
                  Domain_Type.Plain,
                  Domain_Type.Regex,
                ]
                .map(
                  (e) => DropdownMenuItem(
                    value: e,
                    child: Text(domainTypeLabel(l10n, e)),
                  ),
                )
                .toList(),
        onChanged: (v) {
          if (v != null) {
            setState(() => _domainType = v);
          }
        },
      ),
    ),
  ];

  List<Widget> _buildIps(AppLocalizations l10n) => [
    _EntryChips(
      labels: _cidrs,
      onDeleted: (i) => _update(() => _cidrs.removeAt(i)),
    ),
    _EntryInput(
      controller: _ipController,
      label: 'IP / CIDR',
      hint: '1.2.3.0/24',
      errorText: _ipError,
      onSubmit: () => _update(() => _addIps(_ipController.text, l10n)),
    ),
  ];

  List<Widget> _buildApps(AppLocalizations l10n) {
    final canPickInstalled =
        Platform.isAndroid ||
        Platform.isWindows ||
        Platform.isMacOS ||
        Platform.isLinux;
    final canPickFile =
        Platform.isWindows || Platform.isMacOS || Platform.isLinux;
    return [
      _EntryChips(
        labels: _apps
            .map((e) => '${appTypeLabel(l10n, e.type)}: ${e.value}')
            .toList(),
        onDeleted: (i) => _update(() => _apps.removeAt(i)),
      ),
      _EntryInput(
        controller: _appController,
        label: l10n.app,
        hint: Platform.isAndroid
            ? 'com.example.app'
            : Platform.isWindows
            ? 'chrome.exe'
            : null,
        helperText: l10n.caseInsensitive,
        onSubmit: () => _update(() => _addApps(_appController.text)),
        typeSelector: Platform.isAndroid
            ? null
            : _TypeDropdown<AppId_Type>(
                value: _appType,
                items: AppId_Type.values
                    .map(
                      (e) => DropdownMenuItem(
                        value: e,
                        child: Text(appTypeLabel(l10n, e)),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) {
                    setState(() => _appType = v);
                  }
                },
              ),
      ),
      if (canPickInstalled || canPickFile)
        Wrap(
          spacing: 8,
          children: [
            if (canPickInstalled)
              TextButton.icon(
                onPressed: _pickInstalledApps,
                icon: const Icon(Icons.apps_rounded, size: 18),
                label: Text(l10n.selectFromInstalledApps),
              ),
            if (canPickFile)
              TextButton.icon(
                onPressed: _pickFile,
                icon: const Icon(Icons.folder_open_rounded, size: 18),
                label: Text(l10n.selectFromFile),
              ),
          ],
        ),
    ];
  }
}

/// Splits user input into entries. Domains and IPs may be separated by
/// whitespace or commas; app paths may contain spaces, so only new lines
/// separate them.
List<String> _splitEntries(String text, {bool allowSpaces = false}) {
  final separator = allowSpaces ? RegExp(r'[\n\r]+') : RegExp(r'[\s,，;]+');
  return text
      .split(separator)
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();
}

/// Accepts a CIDR or a bare IP address (turned into a single-host CIDR).
String? _normalizeCidr(String input) {
  if (parseCidr(input) != null) {
    return input;
  }
  final ip = InternetAddress.tryParse(input);
  if (ip == null) {
    return null;
  }
  return '${ip.address}/${ip.type == InternetAddressType.IPv4 ? 32 : 128}';
}

class _EntryChips extends StatelessWidget {
  const _EntryChips({required this.labels, required this.onDeleted});
  final List<String> labels;
  final ValueChanged<int> onDeleted;

  @override
  Widget build(BuildContext context) {
    if (labels.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          for (var i = 0; i < labels.length; i++)
            InputChip(
              label: Text(labels[i], overflow: TextOverflow.ellipsis),
              visualDensity: VisualDensity.compact,
              onDeleted: () => onDeleted(i),
            ),
        ],
      ),
    );
  }
}

class _EntryInput extends StatelessWidget {
  const _EntryInput({
    required this.controller,
    required this.label,
    required this.onSubmit,
    this.hint,
    this.helperText,
    this.errorText,
    this.typeSelector,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final VoidCallback onSubmit;
  final Widget? typeSelector;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onSubmitted: (_) => onSubmit(),
      decoration: InputDecoration(
        isDense: true,
        labelText: label,
        hintText: hint,
        helperText: helperText,
        errorText: errorText,
        border: const OutlineInputBorder(),
        prefixIcon: typeSelector == null
            ? null
            : Padding(
                padding: const EdgeInsets.only(left: 4, right: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    typeSelector!,
                    const SizedBox(width: 4),
                    SizedBox(
                      height: 24,
                      child: VerticalDivider(
                        width: 1,
                        color: Theme.of(context).colorScheme.outlineVariant,
                      ),
                    ),
                  ],
                ),
              ),
        suffixIcon: IconButton(
          onPressed: onSubmit,
          tooltip: AppLocalizations.of(context)!.add,
          icon: const Icon(Icons.add_rounded),
        ),
      ),
    );
  }
}

/// The entry type picker inside an input. No focus highlight: a dropdown
/// keeps focus after a pick and would stay highlighted until the user taps
/// elsewhere.
class _TypeDropdown<T> extends StatelessWidget {
  const _TypeDropdown({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton<T>(
        value: value,
        items: items,
        onChanged: onChanged,
        isDense: true,
        focusColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        borderRadius: BorderRadius.circular(8),
        icon: const Icon(Icons.arrow_drop_down_rounded),
      ),
    );
  }
}
