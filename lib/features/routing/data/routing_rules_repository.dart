import 'package:tm/android_app_lists.dart' show AndroidApp;
import 'package:tm/default.dart';
import 'package:tm/protos/vx/router/router.pb.dart';

import 'routing_rules_service.dart';

/// User routing rules: an ordered list per routing mode, checked before the
/// mode's built-in rules.
class RoutingRulesRepository {
  RoutingRulesRepository(this._service);

  final RoutingRulesService _service;

  Future<List<RuleConfig>> loadRules(DefaultRouteMode mode) {
    return _service.getRules(mode);
  }

  Future<void> saveRules(DefaultRouteMode mode, List<RuleConfig> rules) {
    return _service.saveRules(mode, rules);
  }

  /// Adds [rule] at the top of the rules of the routing mode in use.
  Future<void> addRuleToTop(RuleConfig rule) {
    return _service.addRuleToTop(rule);
  }

  /// Android only: in whitelist mode the apps that use the VPN, in the other
  /// modes the apps that skip it entirely.
  Future<List<AndroidApp>> loadAndroidApps(DefaultRouteMode mode) {
    return _service.getAndroidApps(mode);
  }

  Future<void> saveAndroidApps(DefaultRouteMode mode, List<AndroidApp> apps) {
    return _service.saveAndroidApps(mode, apps);
  }
}
