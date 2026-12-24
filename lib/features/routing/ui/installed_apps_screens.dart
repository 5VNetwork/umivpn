import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:installed_apps/installed_apps.dart';
import 'package:tm/protos/vx/common/geo/geo.pbenum.dart';
import 'package:tm/protos/vx/router/router.pbenum.dart';
import 'package:umivpn/l10n/app_localizations.dart';
import 'package:umivpn/common/common.dart';
import 'package:umivpn/utils/desktop_installed_apps.dart';

class AndroidInstalledAppsScreen extends StatefulWidget {
  const AndroidInstalledAppsScreen({
    super.key,
    required this.onSave,
    required this.initiallySelectedPackageNames,
  });
  final void Function(List<AppInfo>) onSave;
  final Set<String> initiallySelectedPackageNames;

  @override
  State<AndroidInstalledAppsScreen> createState() =>
      AndroidInstalledAppsScreenState();
}

class AndroidInstalledAppsScreenState
    extends State<AndroidInstalledAppsScreen> {
  final Map<String, AppInfo> _selected = {};
  final Set<String> _alreadySelected = {};
  final TextEditingController _search = TextEditingController();
  List<AppInfo> _apps = [];
  List<AppInfo> _filtered = [];
  bool _loading = true;
  bool _showSystemApps = false;

  @override
  void initState() {
    super.initState();
    _alreadySelected.addAll(widget.initiallySelectedPackageNames);
    _search.addListener(_filter);
    _load();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final values = await InstalledApps.getInstalledApps(
      excludeSystemApps: !_showSystemApps,
      withIcon: true,
      packageNamePrefix: "",
    );
    values.removeWhere((e) => e.packageName == androidPackageNme);
    setState(() {
      _apps = values;
      _filtered = values;
      _loading = false;
    });
  }

  void _filter() {
    final q = _search.text.trim().toLowerCase();
    setState(() {
      if (q.isEmpty) {
        _filtered = _apps;
      } else {
        _filtered = _apps
            .where(
              (e) =>
                  e.name.toLowerCase().contains(q) ||
                  e.packageName.toLowerCase().contains(q),
            )
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            child: Text(
              _showSystemApps ? l10n.hideSystemApps : l10n.showSystemApps,
            ),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.onSurface,
            ),
            onPressed: () async {
              setState(() {
                _showSystemApps = !_showSystemApps;
                _loading = true;
              });
              await _load();
            },
          ),
          TextButton(
            onPressed: () {
              widget.onSave(_selected.values.toList());
              Navigator.pop(context);
            },
            child: Text(l10n.save),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SearchBar(
                    controller: _search,
                    leading: const Icon(Icons.search),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) {
                      final app = _filtered[index];
                      final isAlreadySelected = _alreadySelected.contains(
                        app.packageName,
                      );
                      final checked =
                          isAlreadySelected ||
                          _selected.containsKey(app.packageName);
                      return CheckboxListTile(
                        value: checked,
                        title: AutoSizeText(app.name, maxLines: 1),
                        subtitle: Text(app.packageName),
                        secondary: app.icon == null
                            ? const Icon(Icons.android)
                            : Image.memory(app.icon!),
                        onChanged: isAlreadySelected
                            ? null
                            : (value) {
                                setState(() {
                                  if (value == true) {
                                    _selected[app.packageName] = app;
                                  } else {
                                    _selected.remove(app.packageName);
                                  }
                                });
                              },
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}

class DesktopInstalledAppsScreen extends StatefulWidget {
  const DesktopInstalledAppsScreen({super.key, required this.onSave});
  final void Function(List<String>) onSave;

  @override
  State<DesktopInstalledAppsScreen> createState() =>
      DesktopInstalledAppsScreenState();
}

class DesktopInstalledAppsScreenState
    extends State<DesktopInstalledAppsScreen> {
  final Set<String> _selected = {};
  final TextEditingController _search = TextEditingController();
  List<DesktopAppInfo> _apps = [];
  List<DesktopAppInfo> _filtered = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _search.addListener(_filter);
    _load();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final values = await DesktopInstalledApps.getInstalledApps();
    final filtered = values
        .where((e) => e.executablePath != null && e.executablePath!.isNotEmpty)
        .toList();
    setState(() {
      _apps = filtered;
      _filtered = filtered;
      _loading = false;
    });
  }

  void _filter() {
    final q = _search.text.trim().toLowerCase();
    setState(() {
      if (q.isEmpty) {
        _filtered = _apps;
      } else {
        _filtered = _apps.where((e) {
          return (e.displayName ?? e.name).toLowerCase().contains(q) ||
              (e.executablePath ?? '').toLowerCase().contains(q);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.selectFromInstalledApps),
        actions: [
          TextButton(
            onPressed: () {
              widget.onSave(_selected.toList());
              Navigator.pop(context);
            },
            child: Text(l10n.save),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SearchBar(
                    controller: _search,
                    leading: const Icon(Icons.search),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) {
                      final app = _filtered[index];
                      final path = app.executablePath!;
                      final checked = _selected.contains(path);
                      return CheckboxListTile(
                        value: checked,
                        title: Text(app.displayName ?? app.name),
                        subtitle: Text(path),
                        onChanged: (value) {
                          setState(() {
                            if (value == true) {
                              _selected.add(path);
                            } else {
                              _selected.remove(path);
                            }
                          });
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}

String domainTypeLabel(AppLocalizations l10n, Domain_Type type) {
  switch (type) {
    case Domain_Type.Plain:
      return l10n.keyword;
    case Domain_Type.Regex:
      return l10n.regularExpression;
    case Domain_Type.RootDomain:
      return l10n.rootDomain;
    case Domain_Type.Full:
      return l10n.exact;
    default:
      return l10n.keyword;
  }
}

String appTypeLabel(AppLocalizations l10n, AppId_Type type) {
  switch (type) {
    case AppId_Type.Keyword:
      return l10n.keyword;
    case AppId_Type.Prefix:
      return l10n.prefix;
    case AppId_Type.Exact:
      return l10n.exact;
    default:
      return l10n.exact;
  }
}
