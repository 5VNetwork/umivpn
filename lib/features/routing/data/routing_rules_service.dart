import 'package:tm/android_app_lists.dart' show AndroidApp;
import 'package:tm/default.dart';
import 'package:tm/protos/vx/router/router.pb.dart';
import 'package:tm/x_controller.dart';

class RoutingRulesService {
  RoutingRulesService(this._xController);

  final XController _xController;

  Future<List<RuleConfig>> getRules(DefaultRouteMode mode) {
    return _xController.getAdvancedRoutingRules(mode);
  }

  Future<void> saveRules(DefaultRouteMode mode, List<RuleConfig> rules) {
    return _xController.setAdvancedRoutingRules(mode, rules);
  }

  Future<void> addRuleToTop(RuleConfig rule) {
    return _xController.addAdvancedRoutingRuleToTop(rule);
  }

  Future<List<AndroidApp>> getAndroidApps(DefaultRouteMode mode) {
    return _xController.getAndroidApps(mode);
  }

  Future<void> saveAndroidApps(DefaultRouteMode mode, List<AndroidApp> apps) {
    return _xController.setAndroidApps(mode, apps);
  }
}
