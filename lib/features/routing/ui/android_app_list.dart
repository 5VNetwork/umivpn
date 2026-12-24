import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tm/android_app_lists.dart' show AndroidApp;
import 'package:tm/default.dart' show DefaultRouteMode;
import 'package:umivpn/features/routing/ui/installed_apps_screens.dart';
import 'package:umivpn/features/routing/ui/routing_rules_view_model.dart';
import 'package:umivpn/l10n/app_localizations.dart';
import 'package:umivpn/main.dart';

/// The Android app list of the selected mode, applied by Android itself when
/// the VPN starts: in whitelist mode the apps that use the VPN, in proxy-all,
/// cn and gfw mode the apps that bypass it. Changes reconnect the VPN.

/// Lets the user pick installed apps and adds them to the list.
Future<void> pickAndroidApps(BuildContext context) async {
  final vm = context.read<RoutingRulesViewModel>();
  await Navigator.of(context).push(
    CupertinoPageRoute(
      builder: (_) => AndroidInstalledAppsScreen(
        initiallySelectedPackageNames: vm.apps
            .map((e) => e.packageName)
            .toSet(),
        onSave: (values) async {
          await vm.addApps([
            for (final v in values)
              AndroidApp(packageName: v.packageName, name: v.name),
          ]);
          _reportError(vm);
        },
      ),
    ),
  );
}

void _reportError(RoutingRulesViewModel vm) {
  if (vm.error != null) {
    snack(vm.error);
  }
}

/// The apps of the list, each with a remove button.
class AndroidAppListCard extends StatelessWidget {
  const AndroidAppListCard({super.key});

  Future<void> _remove(BuildContext context, int index) async {
    final vm = context.read<RoutingRulesViewModel>();
    await vm.removeApp(index);
    _reportError(vm);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final apps = context.watch<RoutingRulesViewModel>().apps;
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: apps.isEmpty
          ? Padding(
              padding: const EdgeInsets.all(20),
              child: Center(child: Text(l10n.noBypassVpnApps)),
            )
          : Column(
              children: [
                for (var i = 0; i < apps.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.android_rounded),
                    title: Text(apps[i].displayName),
                    subtitle: apps[i].name.isNotEmpty
                        ? Text(apps[i].packageName)
                        : null,
                    trailing: IconButton(
                      onPressed: () => _remove(context, i),
                      tooltip: l10n.delete,
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}

/// Entry on the routing page to the app list of the selected mode.
class AndroidAppListTile extends StatelessWidget {
  const AndroidAppListTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final vm = context.watch<RoutingRulesViewModel>();
    final whitelist = vm.selectedMode == DefaultRouteMode.whitelist;
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Icon(
          whitelist ? Icons.verified_user_outlined : Icons.vpn_lock_outlined,
        ),
        title: Text(whitelist ? l10n.whitelistVpnApps : l10n.bypassVpnApps),
        subtitle: Text(l10n.bypassVpnAppsCount(vm.apps.length)),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () => Navigator.of(context).push(
          CupertinoPageRoute(
            builder: (_) => ChangeNotifierProvider.value(
              value: vm,
              child: const _AndroidAppListPage(),
            ),
          ),
        ),
      ),
    );
  }
}

class _AndroidAppListPage extends StatelessWidget {
  const _AndroidAppListPage();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final whitelist =
        context.watch<RoutingRulesViewModel>().selectedMode ==
        DefaultRouteMode.whitelist;
    return Scaffold(
      appBar: AppBar(
        title: Text(whitelist ? l10n.whitelistVpnApps : l10n.bypassVpnApps),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => pickAndroidApps(context),
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.selectFromInstalledApps),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
          children: [
            Text(
              whitelist ? l10n.whitelistRulesHint : l10n.bypassVpnAppsDesc,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            const AndroidAppListCard(),
          ],
        ),
      ),
    );
  }
}
