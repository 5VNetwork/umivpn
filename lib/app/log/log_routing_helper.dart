import 'package:shared_preferences/shared_preferences.dart';
import 'package:tm/advanced_routing_rules.dart';
import 'package:tm/custom_routing_rules.dart' show parseCidr;
import 'package:tm/default.dart';
import 'package:tm/protos/vx/common/geo/geo.pb.dart';
import 'package:tm/protos/vx/common/geo/geo.pbenum.dart';
import 'package:tm/protos/vx/router/router.pb.dart';
import 'package:tm/x_controller.dart';
import 'package:umivpn/features/routing/data/routing_rules_repository.dart';
import 'package:umivpn/features/routing/data/routing_rules_service.dart';

/// Turns "add to proxy/direct" in the log into a routing rule at the top of
/// the rules of the routing mode in use.
class LogRoutingHelper {
  LogRoutingHelper({
    required SharedPreferences pref,
    required XController xController,
  }) : _xController = xController,
       _repository = RoutingRulesRepository(RoutingRulesService(xController));

  final RoutingRulesRepository _repository;
  final XController _xController;

  static AdvancedRuleOutbound _outbound(bool direct) =>
      direct ? AdvancedRuleOutbound.direct : AdvancedRuleOutbound.proxy;

  /// Adds one rule matching all [values] (e.g. every sniffed domain of a
  /// connection).
  Future<void> addDomains({
    required bool direct,
    required Domain_Type type,
    required List<String> values,
  }) async {
    final domains = values
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .map((e) => Domain(type: type, value: e))
        .toList();
    if (domains.isEmpty) {
      return;
    }
    await _repository.addRuleToTop(
      newAdvancedRule(outbound: _outbound(direct), domains: domains),
    );
  }

  Future<void> addDomain({
    required bool direct,
    required Domain_Type type,
    required String value,
  }) => addDomains(direct: direct, type: type, values: [value]);

  Future<void> addVpnBlockDomain({
    required Domain_Type type,
    required String value,
  }) async {
    final v = value.trim();
    if (v.isEmpty) {
      return;
    }
    await _xController.addGeoDomain(vpnBlock, Domain(type: type, value: v));
  }

  Future<void> addIp({required bool direct, required String cidr}) async {
    final value = cidr.trim();
    if (value.isEmpty || parseCidr(value) == null) {
      throw Exception('Invalid cidr: $value');
    }
    await _repository.addRuleToTop(
      newAdvancedRule(outbound: _outbound(direct), cidrs: [value]),
    );
  }

  Future<void> addApp({
    required bool direct,
    required AppId_Type type,
    required String value,
  }) async {
    final v = value.trim();
    if (v.isEmpty) {
      return;
    }
    await _repository.addRuleToTop(
      newAdvancedRule(
        outbound: _outbound(direct),
        apps: [AppId(type: type, value: v)],
      ),
    );
  }
}
