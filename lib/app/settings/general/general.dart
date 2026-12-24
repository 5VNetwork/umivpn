import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_common/common.dart' show desktopPlatform;
import 'package:flutter_common/util/country.dart';
import 'package:flutter_common/widgets/app_bar.dart';
import 'package:gap/gap.dart';
import 'package:launch_at_startup/launch_at_startup.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tm/protos/vx/tun/tun.pb.dart';
import 'package:tm/x_controller.dart';
import 'package:umivpn/app/settings/general/language.dart';
import 'package:umivpn/app/settings/general/country.dart';
import 'package:umivpn/auth/auth_bloc.dart';
import 'package:umivpn/auth/user.dart';
import 'package:umivpn/common/common.dart';
import 'package:tm/ads/start_ad.dart';
import 'package:umivpn/l10n/app_localizations.dart';
import 'package:umivpn/main.dart';
import 'package:umivpn/pref_helper.dart';
import 'package:umivpn/utils/logger.dart';
import 'package:flutter_common/services/auto_update.dart';
import 'package:flutter_common/widgets/progress.dart';
import 'package:country/country.dart';

class GeneralSettingPage extends StatelessWidget {
  const GeneralSettingPage({super.key, this.showAppBar = true});

  final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: showAppBar
          ? adaptiveClosableAppBar(
              context,
              title: AppLocalizations.of(context)!.general,
            )
          : null,
      body: Padding(
        padding: const EdgeInsets.only(top: 8, right: 8),
        child: ListView(
          children: [
            const Padding(
              padding: EdgeInsets.only(
                top: 10,
                bottom: 10,
                left: 16,
                right: 16,
              ),
              child: ThemeModeSetting(),
            ),
            const Divider(),
            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              leading: const Icon(Icons.language),
              title: Text(
                AppLocalizations.of(context)!.language,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              subtitle:
                  Language.fromCode(
                        Localizations.localeOf(context).languageCode,
                      )?.localText !=
                      null
                  ? Text(
                      Language.fromCode(
                        Localizations.localeOf(context).languageCode,
                      )!.localText,
                    )
                  : null,
              trailing: const Icon(Icons.keyboard_arrow_right_rounded),
              onTap: () {
                Navigator.of(context).push(
                  CupertinoPageRoute(
                    builder: (ctx) {
                      return const LanguagePage();
                    },
                  ),
                );
              },
            ),
            // ListTile(
            //   shape: RoundedRectangleBorder(
            //     borderRadius: BorderRadius.circular(10),
            //   ),
            //   leading: const Icon(Icons.flag_outlined),
            //   title: Text(AppLocalizations.of(context)!.currentLocation,
            //       style: Theme.of(context).textTheme.bodyLarge),
            //   subtitle: Text(
            //     _countryLabel(context, context.read<SharedPreferences>()),
            //   ),
            //   trailing: const Icon(Icons.keyboard_arrow_right_rounded),
            //   onTap: () {
            //     Navigator.of(context).push(
            //       CupertinoPageRoute(
            //         builder: (ctx) => const CountrySelectionPage(),
            //       ),
            //     );
            //   },
            // ),
            if (context.watch<AuthRepo>().user?.plan == SubscriptionPlan.air)
              const Column(
                children: [
                  Divider(),
                  Padding(
                    padding: EdgeInsets.only(
                      top: 10,
                      bottom: 10,
                      left: 16,
                      right: 16,
                    ),
                    child: ShowHomeAdsSetting(),
                  ),
                ],
              ),
            // if (isAdPlatforms)
            //   const Column(children: [
            //     Divider(),
            //     Padding(
            //       padding:
            //           EdgeInsets.only(top: 10, bottom: 10, left: 16, right: 16),
            //       child: AppOpenAdsSetting(),
            //     ),
            //   ]),
            // if (Platform.isWindows)
            //   const Column(children: [
            //     Divider(),
            //     Padding(
            //       padding:
            //           EdgeInsets.only(top: 10, bottom: 10, left: 16, right: 16),
            //       child: StartOnBootSetting(),
            //     ),
            //     Divider(),
            //     Padding(
            //       padding:
            //           EdgeInsets.only(top: 10, bottom: 10, left: 16, right: 16),
            //       child: AlwaysOnSetting(),
            //     ),
            //   ]),
            const Divider(),
            const Padding(
              padding: EdgeInsets.only(
                top: 10,
                bottom: 10,
                left: 16,
                right: 16,
              ),
              child: Tun46Setting(),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.only(
                top: 10,
                bottom: 10,
                left: 16,
                right: 16,
              ),
              child: TunRejectIpv6Setting(),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.only(
                top: 10,
                bottom: 10,
                left: 16,
                right: 16,
              ),
              child: Ipv6UseDomainSetting(),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.only(
                top: 10,
                bottom: 10,
                left: 16,
                right: 16,
              ),
              child: EmptyAaaaWithoutIpv6Setting(),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.only(
                top: 10,
                bottom: 10,
                left: 16,
                right: 16,
              ),
              child: FakeDnsAllDomainsSetting(),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.only(
                top: 10,
                bottom: 10,
                left: 16,
                right: 16,
              ),
              child: HijackAllDnsSetting(),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.only(
                top: 10,
                bottom: 10,
                left: 16,
                right: 16,
              ),
              child: DirectFallbackSetting(),
            ),
            if (desktopPlatform) ...const [
              Divider(),
              Padding(
                padding: EdgeInsets.only(
                  top: 10,
                  bottom: 10,
                  left: 16,
                  right: 16,
                ),
                child: ProxyPortSetting(),
              ),
            ],
            const Divider(),
            const Padding(
              padding: EdgeInsets.only(
                top: 10,
                bottom: 10,
                left: 16,
                right: 16,
              ),
              child: PingTestMethodSetting(),
            ),
          ],
        ),
      ),
    );
  }
}

String _countryLabel(BuildContext context, SharedPreferences pref) {
  final selectedCountry = pref.userCountry;
  if (selectedCountry == null || selectedCountry.isEmpty) {
    return AppLocalizations.of(context)!.auto;
  }
  return getLocalizedCountryName(context, selectedCountry);
}

class ShowHomeAdsSetting extends StatelessWidget {
  const ShowHomeAdsSetting({super.key});

  @override
  Widget build(BuildContext context) {
    final showHomeAds = context.watch<ShowHomeAdsNotifier>().show;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              AppLocalizations.of(context)!.showHomeAds,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const Expanded(child: SizedBox()),
            Switch(
              value: showHomeAds,
              onChanged: (value) {
                context.read<ShowHomeAdsNotifier>().setShow(value);
              },
            ),
          ],
        ),
        const Gap(10),
        Text(
          AppLocalizations.of(context)!.showHomeAdsDesc,
          style: Theme.of(context).textTheme.bodySmall!
              .copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

class Tun46Setting extends StatefulWidget {
  const Tun46Setting({super.key});

  @override
  State<Tun46Setting> createState() => _Tun46SettingState();
}

class _Tun46SettingState extends State<Tun46Setting> {
  late TunConfig_TUN46Setting _tun46Setting;

  @override
  void initState() {
    super.initState();
    var setting = context.read<SharedPreferences>().tun46Setting;
    if (Platform.isAndroid && setting == TunConfig_TUN46Setting.DYNAMIC) {
      setting = TunConfig_TUN46Setting.FOUR_ONLY;
      context.read<SharedPreferences>().setTun46Setting(setting);
    }
    if (Platform.isWindows && setting == TunConfig_TUN46Setting.FOUR_ONLY) {
      setting = TunConfig_TUN46Setting.DYNAMIC;
      context.read<SharedPreferences>().setTun46Setting(setting);
    }
    _tun46Setting = setting;
  }

  Future<void> _onSelected(TunConfig_TUN46Setting? value) async {
    if (value == null || value == _tun46Setting) return;
    setState(() => _tun46Setting = value);
    context.read<SharedPreferences>().setTun46Setting(value);
    final xController = context.read<XController>();
    try {
      await xController.restart();
    } catch (e) {
      logger.e('setTun46Setting error', error: e);
      await xController.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final entries = <DropdownMenuEntry<TunConfig_TUN46Setting>>[
      if (!Platform.isWindows)
        DropdownMenuEntry(
          value: TunConfig_TUN46Setting.FOUR_ONLY,
          label: l10n.tun46SettingIpv4Only,
        ),
      DropdownMenuEntry(
        value: TunConfig_TUN46Setting.BOTH,
        label: l10n.tun46SettingIpv4AndIpv6,
      ),
      if (!Platform.isAndroid)
        DropdownMenuEntry(
          value: TunConfig_TUN46Setting.DYNAMIC,
          label: l10n.dependsOnDefaultNic,
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.tunIpv6Settings,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const Gap(10),
        DropdownMenu<TunConfig_TUN46Setting>(
          key: ValueKey(_tun46Setting),
          initialSelection: _tun46Setting,
          requestFocusOnTap: false,
          dropdownMenuEntries: entries,
          onSelected: _onSelected,
        ),
        if (_tun46Setting == TunConfig_TUN46Setting.DYNAMIC) ...[
          const Gap(10),
          Text(
            l10n.dependsOnDefaultNicDesc,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}

class TunRejectIpv6Setting extends StatefulWidget {
  const TunRejectIpv6Setting({super.key});

  @override
  State<TunRejectIpv6Setting> createState() => _TunRejectIpv6SettingState();
}

class _TunRejectIpv6SettingState extends State<TunRejectIpv6Setting> {
  late bool _enabled;

  @override
  void initState() {
    super.initState();
    _enabled = context.read<SharedPreferences>().tunRejectIpv6;
  }

  Future<void> _onChanged(bool value) async {
    if (value == _enabled) return;
    setState(() => _enabled = value);
    context.read<SharedPreferences>().setTunRejectIpv6(value);
    final xController = context.read<XController>();
    try {
      await xController.restart();
    } catch (e) {
      logger.e('setTunRejectIpv6 error', error: e);
      await xController.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.tunRejectIpv6,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            Switch(value: _enabled, onChanged: _onChanged),
          ],
        ),
        const Gap(10),
        Text(
          l10n.tunRejectIpv6Desc,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class EmptyAaaaWithoutIpv6Setting extends StatefulWidget {
  const EmptyAaaaWithoutIpv6Setting({super.key});

  @override
  State<EmptyAaaaWithoutIpv6Setting> createState() =>
      _EmptyAaaaWithoutIpv6SettingState();
}

class _EmptyAaaaWithoutIpv6SettingState
    extends State<EmptyAaaaWithoutIpv6Setting> {
  late bool _enabled;

  @override
  void initState() {
    super.initState();
    _enabled = context.read<SharedPreferences>().emptyAaaaWithoutIpv6;
  }

  Future<void> _onChanged(bool value) async {
    if (value == _enabled) return;
    setState(() => _enabled = value);
    context.read<SharedPreferences>().setEmptyAaaaWithoutIpv6(value);
    final xController = context.read<XController>();
    try {
      await xController.restart();
    } catch (e) {
      logger.e('setEmptyAaaaWithoutIpv6 error', error: e);
      await xController.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.emptyAaaaWithoutIpv6,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            Switch(value: _enabled, onChanged: _onChanged),
          ],
        ),
        const Gap(10),
        Text(
          l10n.emptyAaaaWithoutIpv6Desc,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class Ipv6UseDomainSetting extends StatefulWidget {
  const Ipv6UseDomainSetting({super.key});

  @override
  State<Ipv6UseDomainSetting> createState() => _Ipv6UseDomainSettingState();
}

class _Ipv6UseDomainSettingState extends State<Ipv6UseDomainSetting> {
  late bool _enabled;

  @override
  void initState() {
    super.initState();
    _enabled = context.read<SharedPreferences>().ipv6UseDomain;
  }

  Future<void> _onChanged(bool value) async {
    if (value == _enabled) return;
    setState(() => _enabled = value);
    context.read<SharedPreferences>().setIpv6UseDomain(value);
    final xController = context.read<XController>();
    try {
      await xController.restart();
    } catch (e) {
      logger.e('setIpv6UseDomain error', error: e);
      await xController.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.ipv6UseDomain,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            Switch(value: _enabled, onChanged: _onChanged),
          ],
        ),
        const Gap(10),
        Text(
          l10n.ipv6UseDomainDesc,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class FakeDnsAllDomainsSetting extends StatefulWidget {
  const FakeDnsAllDomainsSetting({super.key});

  @override
  State<FakeDnsAllDomainsSetting> createState() => _FakeDnsAllDomainsSettingState();
}

class _FakeDnsAllDomainsSettingState extends State<FakeDnsAllDomainsSetting> {
  late bool _enabled;

  @override
  void initState() {
    super.initState();
    _enabled = context.read<SharedPreferences>().fakeDnsAllDomains;
  }

  Future<void> _onChanged(bool value) async {
    if (value == _enabled) return;
    setState(() => _enabled = value);
    final prefs = context.read<SharedPreferences>();
    prefs.setFakeDnsAllDomains(value);
    try {
      // Part of the core config, so restart to apply.
      await context.read<XController>().restart();
    } catch (e) {
      logger.e('setFakeDnsAllDomains error', error: e);
      if (mounted) setState(() => _enabled = !value);
      prefs.setFakeDnsAllDomains(!value);
      snack(rootLocalizations()?.failedToChangeFakeDns);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.fakeDnsAllDomains,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            Switch(value: _enabled, onChanged: _onChanged),
          ],
        ),
        const Gap(10),
        Text(
          l10n.fakeDnsAllDomainsDesc,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class HijackAllDnsSetting extends StatefulWidget {
  const HijackAllDnsSetting({super.key});

  @override
  State<HijackAllDnsSetting> createState() => _HijackAllDnsSettingState();
}

class _HijackAllDnsSettingState extends State<HijackAllDnsSetting> {
  late bool _enabled;

  @override
  void initState() {
    super.initState();
    _enabled = context.read<SharedPreferences>().hijackAllDns;
  }

  Future<void> _onChanged(bool value) async {
    if (value == _enabled) return;
    setState(() => _enabled = value);
    final prefs = context.read<SharedPreferences>();
    prefs.setHijackAllDns(value);
    try {
      // Part of the core config, so restart to apply.
      await context.read<XController>().restart();
    } catch (e) {
      logger.e('setHijackAllDns error', error: e);
      if (mounted) setState(() => _enabled = !value);
      prefs.setHijackAllDns(!value);
      snack(rootLocalizations()?.failedToChangeDnsHijack);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.hijackAllDns,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            Switch(value: _enabled, onChanged: _onChanged),
          ],
        ),
        const Gap(10),
        Text(
          l10n.hijackAllDnsDesc,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class DirectFallbackSetting extends StatefulWidget {
  const DirectFallbackSetting({super.key});

  @override
  State<DirectFallbackSetting> createState() => _DirectFallbackSettingState();
}

class _DirectFallbackSettingState extends State<DirectFallbackSetting> {
  late bool _enabled;

  @override
  void initState() {
    super.initState();
    _enabled = context.read<SharedPreferences>().directFallback;
  }

  Future<void> _onChanged(bool value) async {
    if (value == _enabled) return;
    setState(() => _enabled = value);
    final prefs = context.read<SharedPreferences>();
    prefs.setDirectFallback(value);
    try {
      // Part of the core config, so restart to apply.
      await context.read<XController>().restart();
    } catch (e) {
      logger.e('setDirectFallback error', error: e);
      if (mounted) setState(() => _enabled = !value);
      prefs.setDirectFallback(!value);
      snack(rootLocalizations()?.failedToChangeDirectFallback);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.directFallback,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            Switch(value: _enabled, onChanged: _onChanged),
          ],
        ),
        const Gap(10),
        Text(
          l10n.directFallbackDesc,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class ProxyPortSetting extends StatefulWidget {
  const ProxyPortSetting({super.key});

  @override
  State<ProxyPortSetting> createState() => _ProxyPortSettingState();
}

class _ProxyPortSettingState extends State<ProxyPortSetting> {
  late final TextEditingController _httpController;
  late final TextEditingController _socksController;
  late int _savedHttp;
  late int _savedSocks;
  late bool _fixed;
  String? _error;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final prefs = context.read<SharedPreferences>();
    _fixed = prefs.proxyPortFixed;
    _savedHttp = prefs.httpProxyPort;
    _savedSocks = prefs.socksProxyPort;
    _httpController = TextEditingController(text: '$_savedHttp')
      ..addListener(_onTextChanged);
    _socksController = TextEditingController(text: '$_savedSocks')
      ..addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _httpController.dispose();
    _socksController.dispose();
    super.dispose();
  }

  void _onTextChanged() => setState(() => _error = null);

  int? _parse(String text) {
    final port = int.tryParse(text.trim());
    if (port == null || port < 1 || port > 65535) return null;
    return port;
  }

  bool get _dirty =>
      _httpController.text.trim() != '$_savedHttp' ||
      _socksController.text.trim() != '$_savedSocks';

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final http = _parse(_httpController.text);
    final socks = _parse(_socksController.text);
    if (http == null || socks == null) {
      setState(() => _error = l10n.invalidPort);
      return;
    }
    if (http == socks) {
      setState(() => _error = l10n.proxyPortsMustDiffer);
      return;
    }
    final prefs = context.read<SharedPreferences>();
    prefs.setHttpProxyPort(http);
    prefs.setSocksProxyPort(socks);
    setState(() {
      _savedHttp = http;
      _savedSocks = socks;
    });
    await _restart();
  }

  Future<void> _onModeSelected(bool? fixed) async {
    if (fixed == null || fixed == _fixed) return;
    context.read<SharedPreferences>().setProxyPortFixed(fixed);
    setState(() {
      _fixed = fixed;
      _error = null;
    });
    await _restart();
  }

  /// Ports only matter in system proxy mode, so restart only then.
  Future<void> _restart() async {
    final prefs = context.read<SharedPreferences>();
    if (prefs.inboundMode != InboundMode.systemProxy) return;
    final xController = context.read<XController>();
    setState(() => _saving = true);
    try {
      await xController.restart();
    } catch (e) {
      logger.e('setProxyPort error', error: e);
      await xController.stop();
    }
    if (mounted) setState(() => _saving = false);
  }

  void _reset() {
    _httpController.text = '$defaultHttpProxyPort';
    _socksController.text = '$defaultSocksProxyPort';
  }

  Widget _portField(TextEditingController controller, String label) {
    return SizedBox(
      width: 140,
      child: TextField(
        controller: controller,
        enabled: !_saving,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(5),
        ],
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.proxyPorts, style: Theme.of(context).textTheme.bodyLarge),
        const Gap(10),
        DropdownMenu<bool>(
          key: ValueKey(_fixed),
          initialSelection: _fixed,
          enabled: !_saving,
          requestFocusOnTap: false,
          dropdownMenuEntries: [
            DropdownMenuEntry(value: false, label: l10n.proxyPortRandom),
            DropdownMenuEntry(value: true, label: l10n.proxyPortFixed),
          ],
          onSelected: _onModeSelected,
        ),
        if (_fixed) ...[
          const Gap(10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _portField(_httpController, 'HTTP'),
              _portField(_socksController, 'SOCKS'),
              FilledButton(
                onPressed: _saving || !_dirty ? null : _save,
                child: Text(l10n.save),
              ),
              TextButton(
                onPressed: _saving ? null : _reset,
                child: Text(l10n.reset),
              ),
            ],
          ),
          if (_error != null) ...[
            const Gap(6),
            Text(
              _error!,
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ],
        ],
        const Gap(10),
        Text(
          _fixed ? l10n.proxyPortFixedDesc : l10n.proxyPortRandomDesc,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class PingTestMethodSetting extends StatefulWidget {
  const PingTestMethodSetting({super.key});

  @override
  State<PingTestMethodSetting> createState() => _PingTestMethodSettingState();
}

class _PingTestMethodSettingState extends State<PingTestMethodSetting> {
  late bool _useRtt;

  @override
  void initState() {
    super.initState();
    _useRtt = context.read<SharedPreferences>().useRttPing;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.pingTestMethod, style: Theme.of(context).textTheme.bodyLarge),
        const Gap(10),
        DropdownMenu<bool>(
          initialSelection: _useRtt,
          requestFocusOnTap: false,
          dropdownMenuEntries: [
            DropdownMenuEntry(value: true, label: l10n.pingRtt),
            DropdownMenuEntry(value: false, label: l10n.pingReal),
          ],
          onSelected: (value) {
            if (value == null || value == _useRtt) return;
            context.read<SharedPreferences>().setUseRttPing(value);
            setState(() => _useRtt = value);
          },
        ),
        const Gap(10),
        Text(
          _useRtt ? l10n.pingRttDesc : l10n.pingRealDesc,
          style: Theme.of(context).textTheme.bodySmall!
              .copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

class ThemeModeSetting extends StatefulWidget {
  const ThemeModeSetting({super.key});

  @override
  State<ThemeModeSetting> createState() => _ThemeModeSettingState();
}

class _ThemeModeSettingState extends State<ThemeModeSetting> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  void initState() {
    super.initState();
    _themeMode = context.read<SharedPreferences>().themeMode;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.themeMode,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const Gap(10),
        DropdownMenu<ThemeMode>(
          initialSelection: _themeMode,
          requestFocusOnTap: false,
          dropdownMenuEntries: [
            DropdownMenuEntry(
              value: ThemeMode.light,
              label: AppLocalizations.of(context)!.light,
            ),
            DropdownMenuEntry(
              value: ThemeMode.dark,
              label: AppLocalizations.of(context)!.dark,
            ),
            DropdownMenuEntry(
              value: ThemeMode.system,
              label: AppLocalizations.of(context)!.system,
            ),
          ],
          onSelected: (value) {
            context.read<SharedPreferences>().setThemeMode(
              value ?? ThemeMode.system,
            );
            App.of(context)?.setThemeMode(value);
            setState(() {
              _themeMode = value ?? ThemeMode.system;
            });
          },
        ),
      ],
    );
  }
}

class StartOnBootSetting extends StatefulWidget {
  const StartOnBootSetting({super.key});

  @override
  State<StartOnBootSetting> createState() => _StartOnBootSettingState();
}

class _StartOnBootSettingState extends State<StartOnBootSetting> {
  bool _startOnBoot = false;

  @override
  void initState() {
    super.initState();
    _startOnBoot = context.read<SharedPreferences>().startOnBoot;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              AppLocalizations.of(context)!.startOnBoot,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            Expanded(child: SizedBox()),
            Switch(
              value: _startOnBoot,
              onChanged: (value) async {
                context.read<SharedPreferences>().setStartOnBoot(value);
                setState(() {
                  _startOnBoot = value;
                });
                if (value) {
                  await launchAtStartup.enable();
                } else {
                  await launchAtStartup.disable();
                }
              },
            ),
          ],
        ),
        const Gap(10),
        Text(
          AppLocalizations.of(context)!.startOnBootDesc,
          style: Theme.of(context).textTheme.bodySmall!
              .copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

// class AppOpenAdsSetting extends StatefulWidget {
//   const AppOpenAdsSetting({super.key});

//   @override
//   State<AppOpenAdsSetting> createState() => _AppOpenAdsSettingState();
// }

// class _AppOpenAdsSettingState extends State<AppOpenAdsSetting> {
//   bool _enableAppOpenAds = false;

//   @override
//   void initState() {
//     super.initState();
//     _enableAppOpenAds = context.read<SharedPreferences>().enableAppOpenAds;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Text(AppLocalizations.of(context)!.enableAppOpenAds,
//                 style: Theme.of(context).textTheme.bodyLarge),
//             const Expanded(child: SizedBox()),
//             Switch(
//               value: _enableAppOpenAds,
//               onChanged: (value) {
//                 context.read<SharedPreferences>().setEnableAppOpenAds(value);
//                 setState(() {
//                   _enableAppOpenAds = value;
//                 });
//                 context.read<OpenAdManager>().setOpenAdEnabled(value);
//               },
//             ),
//           ],
//         ),
//         const Gap(10),
//         Text(AppLocalizations.of(context)!.enableAppOpenAdsDesc,
//             style: Theme.of(context).textTheme.bodySmall!.copyWith(
//                   color: Theme.of(context).colorScheme.onSurfaceVariant,
//                 )),
//       ],
//     );
//   }
// }

class AlwaysOnSetting extends StatefulWidget {
  const AlwaysOnSetting({super.key});

  @override
  State<AlwaysOnSetting> createState() => _AlwaysOnSettingState();
}

class _AlwaysOnSettingState extends State<AlwaysOnSetting> {
  bool _alwaysOn = false;

  @override
  void initState() {
    super.initState();
    _alwaysOn = context.read<SharedPreferences>().alwaysOn;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              AppLocalizations.of(context)!.alwaysOn,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const Expanded(child: SizedBox()),
            Switch(
              value: _alwaysOn,
              onChanged: (value) {
                context.read<SharedPreferences>().setAlwaysOn(value);
                setState(() {
                  _alwaysOn = !_alwaysOn;
                });
              },
            ),
          ],
        ),
        const Gap(10),
        Text(
          AppLocalizations.of(context)!.alwaysOnDesc,
          style: Theme.of(context).textTheme.bodySmall!
              .copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
