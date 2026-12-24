import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tm/protos/vx/tun/tun.pb.dart';
import 'package:umivpn/app/home.dart';
import 'package:umivpn/common/common.dart';
import 'package:umivpn/l10n/app_localizations.dart';
import 'package:tm/default.dart';

const defaultHttpProxyPort = 10800;
const defaultSocksProxyPort = 10801;

extension PrefHelperExtension on SharedPreferences {
  bool get enableDebugLog {
    return getBool('enableDebugLog') ?? false;
  }

  void setEnableDebugLog(bool enable) {
    setBool('enableDebugLog', enable);
  }

  bool get initialLaunch {
    return getBool('initialLaunch') ?? false;
  }

  void setInitialLaunch() {
    setBool('initialLaunch', true);
  }

  bool get hasShownVpnServiceInfo {
    return getBool('hasShownVpnServiceInfo') ?? false;
  }

  void setHasShownVpnServiceInfo(bool value) {
    setBool('hasShownVpnServiceInfo', value);
  }

  bool get hasShownDirectAppTip {
    return getBool('hasShownDirectAppTip') ?? false;
  }

  void setHasShownDirectAppTip(bool value) {
    setBool('hasShownDirectAppTip', value);
  }

  bool get hasShownPrivacyInfo {
    return getBool('hasShownPrivacyInfo') ?? false;
  }

  void setHasShownPrivacyInfo(bool value) {
    setBool('hasShownPrivacyInfo', value);
  }

  // return either a string or a RouteMode
  DefaultRouteMode get routingMode {
    final mode = getInt('routingMode');
    if (mode == null ||
        mode < 0 ||
        mode >= DefaultRouteMode.values.length) {
      return DefaultRouteMode.proxyAll;
    }
    final value = DefaultRouteMode.values[mode];
    if (!Platform.isAndroid && value == DefaultRouteMode.whitelist) {
      return DefaultRouteMode.proxyAll;
    }
    return value;
  }

  void setRoutingMode(DefaultRouteMode mode) {
    setInt('routingMode', mode.index);
  }

  bool get enableLog {
    return getBool('enableLog') ?? false;
  }

  set enableLog(bool enable) {
    setBool('enableLog', enable);
  }

  bool get showApp {
    return getBool('showApp') ?? true;
  }

  void setShowApp(bool show) {
    setBool('showApp', show);
  }

  bool get showHandler {
    return getBool('showHandler') ?? false;
  }

  void setShowHandler(bool show) {
    setBool('showHandler', show);
  }

  bool get showSessionOngoing {
    return getBool('showSessionOngoing') ?? true;
  }

  void setShowSessionOngoing(bool show) {
    setBool('showSessionOngoing', show);
  }

  bool get showRealtimeUsage {
    return getBool('showRealtimeUsage') ?? false;
  }

  void setShowRealtimeUsage(bool show) {
    setBool('showRealtimeUsage', show);
  }

  bool get dismissDuplicateSessions {
    return getBool('dismissDuplicateSessions') ?? true;
  }

  void setDismissDuplicateSessions(bool dismiss) {
    setBool('dismissDuplicateSessions', dismiss);
  }

  DateTime? get lastGeoUpdate {
    final time = getInt('lastGeoUpdate');
    if (time == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(time);
  }

  void setLastGeoUpdate(DateTime time) {
    setInt('lastGeoUpdate', time.millisecondsSinceEpoch);
  }

  bool get autoUpdate {
    return getBool('autoUpdate') ?? true;
  }

  void setAutoUpdate(bool enable) {
    setBool('autoUpdate', enable);
  }

  /// Last time the app checked for updates (stored as milliseconds since epoch)
  int? get lastUpdateCheckTime {
    return getInt('lastUpdateCheckTime');
  }

  void setLastUpdateCheckTime(int timestamp) {
    setInt('lastUpdateCheckTime', timestamp);
  }

  String? get downloadedInstallerPath {
    return getString('downloadedInstallerPath');
  }

  void setDownloadedInstallerPath(String? path) {
    if (path == null) {
      remove('downloadedInstallerPath');
    } else {
      setString('downloadedInstallerPath', path);
    }
  }

  String? get skipVersion {
    return getString('skipVersion');
  }

  void setSkipVersion(String version) {
    setString('skipVersion', version);
  }

  Language? get language {
    final i = getInt('language');
    if (i == null) return null;
    return Language.values[i];
  }

  void setLanguage(Language? language) {
    if (language == null) {
      remove('language');
    } else {
      setInt('language', language.index);
    }
  }

  bool get hasShownOnce {
    return getBool('hasShownOnce') ?? false;
  }

  void setHasShownOnce(bool show) {
    setBool('hasShownOnce', show);
  }

  bool get hasShownWelcome {
    return getBool('hasShownWelcome') ?? false;
  }

  void setHasShownWelcome(bool show) {
    setBool('hasShownWelcome', show);
  }

  double? get windowX {
    return getDouble('windowX');
  }

  void setWindowX(double x) {
    setDouble('windowX', x);
  }

  double? get windowY {
    return getDouble('windowY');
  }

  void setWindowY(double x) {
    setDouble('windowY', x);
  }

  double get windowWidth {
    return getDouble('windowWidth') ?? 360;
  }

  void setWindowWidth(double x) {
    setDouble('windowWidth', x);
  }

  double get windowHeight {
    return getDouble('windowHeight') ?? 740;
  }

  void setWindowHeight(double x) {
    setDouble('windowHeight', x);
  }

  bool get shareLog {
    if (isPkg) {
      return false;
    }
    return getBool('shareLog') ?? isProduction();
  }

  void setShareLog(bool enable) {
    setBool('shareLog', enable);
  }

  DateTime? get lastUploadTime {
    final time = getInt('lastLogUploadTime');
    if (time == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(time);
  }

  void setLastUploadTime(DateTime time) {
    setInt('lastLogUploadTime', time.millisecondsSinceEpoch);
  }

  ThemeMode get themeMode {
    final mode = getInt('themeMode');
    if (mode == null) return ThemeMode.system;
    return ThemeMode.values[mode];
  }

  void setThemeMode(ThemeMode mode) {
    setInt('themeMode', mode.index);
  }

  bool get alwaysOn {
    if (Platform.isMacOS || Platform.isAndroid || Platform.isIOS) {
      return false;
    }
    return getBool('alwaysOn') ?? false;
  }

  void setAlwaysOn(bool enable) {
    setBool('alwaysOn', enable);
  }

  bool get startOnBoot {
    return getBool('startOnBoot') ?? false;
  }

  void setStartOnBoot(bool enable) {
    setBool('startOnBoot', enable);
  }

  // if a user clicks connect, set this to true.
  // if a user clicks disconnect, set this to false.
  bool get connect {
    return getBool('connect') ?? false;
  }

  void setConnect(bool enable) {
    setBool('connect', enable);
  }

  Countries? get countries {
    final json = getString('countries');
    if (json == null) return null;
    return Countries.fromJson(jsonDecode(json));
  }

  void setCountries(String json) {
    setString('countries', json);
  }

  InboundMode get inboundMode {
    final mode = getInt('inboundMode');
    if (mode == null) {
      if (isWinStore) {
        return InboundMode.systemProxy;
      } else {
        return InboundMode.tun;
      }
    }
    return InboundMode.values[mode];
  }

  void setInboundMode(InboundMode mode) {
    setInt('inboundMode', mode.index);
  }

  /// If true, the proxy inbounds in system proxy mode listen on
  /// [httpProxyPort] and [socksProxyPort] without checking availability.
  /// Otherwise the default ports are tried and random unused ports are used
  /// if they are taken.
  bool get proxyPortFixed {
    return getBool('proxyPortFixed') ?? false;
  }

  void setProxyPortFixed(bool fixed) {
    setBool('proxyPortFixed', fixed);
  }

  /// Local port of the http proxy inbound in fixed proxy port mode.
  int get httpProxyPort {
    return getInt('httpProxyPort') ?? defaultHttpProxyPort;
  }

  void setHttpProxyPort(int port) {
    setInt('httpProxyPort', port);
  }

  /// Local port of the socks proxy inbound in fixed proxy port mode.
  int get socksProxyPort {
    return getInt('socksProxyPort') ?? defaultSocksProxyPort;
  }

  void setSocksProxyPort(int port) {
    setInt('socksProxyPort', port);
  }

  TunConfig_TUN46Setting get tun46Setting {
    final setting = getInt('tun46Setting');
    if (setting == null) {
      return Platform.isWindows
          ? TunConfig_TUN46Setting.DYNAMIC
          : TunConfig_TUN46Setting.FOUR_ONLY;
    }
    final value = TunConfig_TUN46Setting.values[setting];
    if (Platform.isAndroid && value == TunConfig_TUN46Setting.DYNAMIC) {
      return TunConfig_TUN46Setting.FOUR_ONLY;
    }
    if (Platform.isWindows && value == TunConfig_TUN46Setting.FOUR_ONLY) {
      return TunConfig_TUN46Setting.DYNAMIC;
    }
    return value;
  }

  void setTun46Setting(TunConfig_TUN46Setting setting) {
    setInt('tun46Setting', setting.value);
  }

  bool get tunRejectIpv6 {
    return getBool('tunRejectIpv6') ?? true;
  }

  void setTunRejectIpv6(bool enable) {
    setBool('tunRejectIpv6', enable);
  }

  bool get ipv6UseDomain {
    return getBool('ipv6UseDomain') ?? true;
  }

  void setIpv6UseDomain(bool enable) {
    setBool('ipv6UseDomain', enable);
  }

  bool get emptyAaaaWithoutIpv6 {
    return getBool('emptyAaaaWithoutIpv6') ?? false;
  }

  void setEmptyAaaaWithoutIpv6(bool enable) {
    setBool('emptyAaaaWithoutIpv6', enable);
  }

  bool get fakeDns {
    return getBool('fakeDns') ?? true;
  }

  void setFakeDns(bool enable) {
    setBool('fakeDns', enable);
  }

  /// If true, FakeDNS answers A/AAAA queries of all domains, not only the
  /// domains that go proxy. Takes effect on next config build.
  bool get fakeDnsAllDomains {
    return getBool('fakeDnsAllDomains') ?? true;
  }

  void setFakeDnsAllDomains(bool enable) {
    setBool('fakeDnsAllDomains', enable);
  }

  /// If true, all dns queries (port 53) entering the tun are hijacked by the
  /// dns handler. Otherwise only queries sent to the tun's default dns
  /// servers are hijacked. Takes effect on next config build.
  bool get hijackAllDns {
    return getBool('hijackAllDns') ?? true;
  }

  void setHijackAllDns(bool enable) {
    setBool('hijackAllDns', enable);
  }

  /// If true, a direct (freedom) dial to an ip that has not succeeded after
  /// 3 seconds also dials the sniffed domain and uses whichever connects
  /// first. Takes effect on next config build.
  bool get directFallback {
    return getBool('directFallback') ?? true;
  }

  void setDirectFallback(bool enable) {
    setBool('directFallback', enable);
  }

  bool get hysteriaRejectQuic {
    return getBool('hysteriaRejectQuic') ?? true;
  }

  void setHysteriaRejectQuic(bool enable) {
    setBool('hysteriaRejectQuic', enable);
  }

  /// If true, latency tests report the RTT to the server address; otherwise
  /// they report the time a real request through the node takes.
  bool get useRttPing {
    return getBool('useRttPing') ?? true;
  }

  void setUseRttPing(bool value) {
    setBool('useRttPing', value);
  }

  bool get balanceMode {
    return getBool('balanceMode') ?? false;
  }

  void setBalanceMode(bool enable) {
    setBool('balanceMode', enable);
  }

  String get selectedCountry {
    return getString('selectedCountry') ?? '';
  }

  void setSelectedCountry(String country) {
    setString('selectedCountry', country);
  }

  /// 0 means select by area (country), not by specific server.
  int get selectedServerId {
    return getInt('selectedServerId') ?? 0;
  }

  void setSelectedServerId(int serverId) {
    setInt('selectedServerId', serverId);
  }

  /// Empty means not pinned to a specific handler tag.
  String get selectedHandlerTag {
    return getString('selectedHandlerTag') ?? '';
  }

  void setSelectedHandlerTag(String tag) {
    setString('selectedHandlerTag', tag);
  }

  String? get userCountry {
    return getString('userCountry');
  }

  void setUserCountry(String country) {
    setString('userCountry', country);
  }

  bool get enableAppOpenAds {
    return getBool('enableAppOpenAds') ?? true;
  }

  void setEnableAppOpenAds(bool enable) {
    setBool('enableAppOpenAds', enable);
  }

  /// Home page promotional ads. Air users can turn this off in Settings.
  bool get showHomeAds {
    return getBool('showHomeAds') ?? true;
  }

  void setShowHomeAds(bool enable) {
    setBool('showHomeAds', enable);
  }

  String? get installedWindowsServiceVersion {
    return getString('installedWindowsServiceVersion');
  }

  void setInstalledWindowsServiceVersion(String version) {
    setString('installedWindowsServiceVersion', version);
  }

  bool get needReInstallWindowsService {
    return getBool('needReInstallWindowsService') ?? false;
  }

  void setNeedReInstallWindowsService(bool need) {
    setBool('needReInstallWindowsService', need);
  }

  DateTime? get firstOpenAt {
    final time = getInt('firstOpenAt');
    if (time == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(time);
  }

  void setFirstOpenAt(DateTime time) {
    setInt('firstOpenAt', time.millisecondsSinceEpoch);
  }

  DateTime? get lastReviewPromptAt {
    final time = getInt('lastReviewPromptAt');
    if (time == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(time);
  }

  void setLastReviewPromptAt(DateTime time) {
    setInt('lastReviewPromptAt', time.millisecondsSinceEpoch);
  }
}

/// Reactive preference for whether home page ads are shown (air plan toggle).
class ShowHomeAdsNotifier extends ChangeNotifier {
  ShowHomeAdsNotifier(this._pref) : _show = _pref.showHomeAds;

  final SharedPreferences _pref;
  bool _show;

  bool get show => _show;

  void setShow(bool value) {
    if (_show == value) return;
    _show = value;
    _pref.setShowHomeAds(value);
    notifyListeners();
  }
}

enum InboundMode {
  tun(),
  systemProxy();

  const InboundMode();

  String toLocalString(BuildContext ctx) {
    switch (this) {
      // case InboundMode.wfp:
      //   return 'WFP';
      case InboundMode.systemProxy:
        return AppLocalizations.of(ctx)!.systemProxy;
      case InboundMode.tun:
        return 'TUN';
    }
  }

  String description(BuildContext ctx) {
    switch (this) {
      case InboundMode.systemProxy:
        return AppLocalizations.of(ctx)!.inboundSystemProxyDescription;
      case InboundMode.tun:
        return AppLocalizations.of(ctx)!.inboundTunDescription;
    }
  }
}

enum Language {
  zh(Locale('zh', 'CN'), '简体中文(中国)'),
  en(Locale('en'), 'English(United States)');

  final Locale locale;
  final String localText;

  static Language? fromCode(String code) {
    if (code == 'zh') return zh;
    if (code == 'en') return en;
    return null;
  }

  const Language(this.locale, this.localText);
}
