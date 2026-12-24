import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_common/widgets/app_bar.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tm/advanced_routing_rules.dart';
import 'package:tm/default.dart';
import 'package:tm/fetch_result_provider.dart';
import 'package:tm/protos/vx/router/router.pb.dart';
import 'package:tm/x_controller.dart';
import 'package:umivpn/features/routing/data/routing_rules_repository.dart';
import 'package:umivpn/features/routing/data/routing_rules_service.dart';
import 'package:umivpn/features/routing/ui/android_app_list.dart';
import 'package:umivpn/features/routing/ui/route_rule_form.dart';
import 'package:umivpn/features/routing/ui/routing_rules_view_model.dart';
import 'package:umivpn/features/routing/ui/rule_handler_picker.dart';
import 'package:umivpn/l10n/app_localizations.dart';
import 'package:umivpn/main.dart';
import 'package:umivpn/pref_helper.dart';

/// The user's routing rules of each routing mode: an ordered list checked
/// from top to bottom before the mode's built-in rules.
class RoutingRulesPage extends StatelessWidget {
  const RoutingRulesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => RoutingRulesViewModel(
        RoutingRulesRepository(
          RoutingRulesService(context.read<XController>()),
        ),
        mode: context.read<SharedPreferences>().routingMode,
      ),
      child: const _RoutingRulesView(),
    );
  }
}

class _RoutingRulesView extends StatelessWidget {
  const _RoutingRulesView();

  Future<void> _onAdd(BuildContext context) async {
    final vm = context.read<RoutingRulesViewModel>();
    final rule = await showRouteRuleEditor(context);
    if (rule == null) {
      return;
    }
    await vm.add(rule);
    _reportError(vm);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final vm = context.watch<RoutingRulesViewModel>();
    final hintStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Scaffold(
      appBar: adaptiveClosableAppBar(context, title: l10n.routing),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: vm.loading ? null : () => _onAdd(context),
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.addRule),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: SegmentedButton<DefaultRouteMode>(
                segments:
                    DefaultRouteMode.availableModes(
                          isAndroid: Platform.isAndroid,
                        )
                        .map(
                          (m) => ButtonSegment(
                            value: m,
                            label: Text(m.toLocalString(l10n)),
                          ),
                        )
                        .toList(),
                selected: {vm.selectedMode},
                onSelectionChanged: (v) => vm.changeMode(v.first),
              ),
            ),
            Expanded(
              child: vm.loading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                      children: [
                        Text(l10n.routingRulesHint, style: hintStyle),
                        const SizedBox(height: 12),
                        if (vm.hasApps) ...[
                          const AndroidAppListTile(),
                          const SizedBox(height: 12),
                        ],
                        const _RuleList(),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

void _reportError(RoutingRulesViewModel vm) {
  if (vm.error != null) {
    snack(vm.error);
  }
}

class _RuleList extends StatelessWidget {
  const _RuleList();

  Future<void> _onEdit(BuildContext context, int index) async {
    final vm = context.read<RoutingRulesViewModel>();
    final rule = await showRouteRuleEditor(context, rule: vm.rules[index]);
    if (rule == null) {
      return;
    }
    await vm.replace(index, rule);
    _reportError(vm);
  }

  Future<void> _onDelete(BuildContext context, int index) async {
    final vm = context.read<RoutingRulesViewModel>();
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteRuleConfirm),
        content: Text(ruleTitle(l10n, vm.rules[index])),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }
    await vm.remove(index);
    _reportError(vm);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final vm = context.watch<RoutingRulesViewModel>();
    if (vm.rules.isEmpty) {
      return Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Text(l10n.noRoutingRules, textAlign: TextAlign.center),
          ),
        ),
      );
    }
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: ReorderableListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        buildDefaultDragHandles: false,
        itemCount: vm.rules.length,
        onReorderItem: (oldIndex, newIndex) async {
          await vm.reorder(oldIndex, newIndex);
          _reportError(vm);
        },
        itemBuilder: (context, index) {
          final rule = vm.rules[index];
          return Column(
            key: ObjectKey(rule),
            mainAxisSize: MainAxisSize.min,
            children: [
              if (index > 0) const Divider(height: 1),
              ListTile(
                contentPadding: const EdgeInsets.only(left: 4, right: 4),
                leading: ReorderableDragStartListener(
                  index: index,
                  child: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(Icons.drag_indicator_rounded),
                  ),
                ),
                title: Row(
                  children: [
                    Flexible(
                      child: Text(
                        ruleTitle(l10n, rule),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(child: _DestinationBadge(rule: rule)),
                  ],
                ),
                subtitle: Text(
                  ruleEntries(rule).join(', '),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () => _onEdit(context, index),
                trailing: IconButton(
                  onPressed: () => _onDelete(context, index),
                  tooltip: l10n.delete,
                  icon: const Icon(Icons.delete_outline),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// The rule's name, or what it matches when it has none.
String ruleTitle(AppLocalizations l10n, RuleConfig rule) {
  if (rule.ruleName.trim().isNotEmpty) {
    return rule.ruleName;
  }
  return switch (AdvancedRuleMatch.of(rule)) {
    AdvancedRuleMatch.domain || null => l10n.ruleDomains,
    AdvancedRuleMatch.ip => l10n.ruleIps,
    AdvancedRuleMatch.app => l10n.ruleApps,
  };
}

/// The domains, IPs or apps a rule matches.
List<String> ruleEntries(RuleConfig rule) => [
  for (final c in rule.conditions) ...[
    ...c.geoDomains.map((e) => e.value),
    ...c.dstCidrs,
    ...c.appIds.map((e) => e.value),
  ],
];

class _DestinationBadge extends StatelessWidget {
  const _DestinationBadge({required this.rule});
  final RuleConfig rule;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final outbound = AdvancedRuleOutbound.of(rule);
    final node =
        outbound == AdvancedRuleOutbound.handler && canRouteToHandler(context)
        ? resolveRuleHandlerOption(
            context,
            context.watch<FetchResultProvider>().fetchResult,
            advancedRuleHandlerTag(rule),
          )
        : null;
    final (label, bg, fg) = switch (outbound) {
      AdvancedRuleOutbound.proxy => (
        l10n.proxy,
        scheme.primaryContainer,
        scheme.onPrimaryContainer,
      ),
      AdvancedRuleOutbound.direct => (
        l10n.direct,
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
      ),
      // a node that cannot be used: matching connections fail
      AdvancedRuleOutbound.handler when node == null => (
        l10n.node,
        scheme.errorContainer,
        scheme.onErrorContainer,
      ),
      AdvancedRuleOutbound.handler => (
        node!.title,
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: fg),
      ),
    );
  }
}
