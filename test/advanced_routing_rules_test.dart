import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:tm/advanced_routing_rules.dart';
import 'package:tm/android_app_lists.dart';
import 'package:tm/custom_routing_rules.dart';
import 'package:tm/default.dart';
import 'package:tm/protos/vx/common/geo/geo.pb.dart';
import 'package:tm/protos/vx/router/router.pb.dart';

List<String> _pkgs(List<AndroidApp> apps) =>
    apps.map((e) => e.packageName).toList();

void main() {
  group('AdvancedRuleOutbound', () {
    test('round-trips through RuleConfig', () {
      for (final o in AdvancedRuleOutbound.values) {
        final r = RuleConfig();
        o.applyTo(r, handlerTag: '1-trojan-1.1.1.1-US');
        expect(AdvancedRuleOutbound.of(r), o);
      }
    });

    test('maps to the proxy selector, direct handler and a node', () {
      final proxy = RuleConfig();
      AdvancedRuleOutbound.proxy.applyTo(proxy);
      expect(proxy.selectorTag, defaultProxySelectorTag);
      expect(proxy.outboundTag, isEmpty);

      final direct = RuleConfig();
      AdvancedRuleOutbound.direct.applyTo(direct);
      expect(direct.outboundTag, directHandlerTag);
      expect(direct.selectorTag, isEmpty);

      final node = RuleConfig(selectorTag: 'x');
      AdvancedRuleOutbound.handler.applyTo(
        node,
        handlerTag: '12-hysteria-v2-1.2.3.4-JP',
      );
      expect(node.selectorTag, isEmpty);
      expect(node.outboundTag, 'rule:12-hysteria-v2-1.2.3.4-JP');
      expect(advancedRuleHandlerTag(node), '12-hysteria-v2-1.2.3.4-JP');
      expect(advancedRuleHandlerTag(proxy), isEmpty);
    });

    test('a rule without outbound goes through proxy', () {
      expect(AdvancedRuleOutbound.of(RuleConfig()), AdvancedRuleOutbound.proxy);
    });
  });

  group('resolveRuleHandlerTag', () {
    const available = [
      '1-trojan-::2-US',
      '1-trojan-2.2.2.2-US',
      '1-hysteria-v2-3.3.3.3-US',
    ];
    test('matches like umi-go', () {
      expect(
        resolveRuleHandlerTag('1-hysteria-v2-3.3.3.3-US', available),
        '1-hysteria-v2-3.3.3.3-US',
      );
      // address changed: same server and protocol, same ip version first
      expect(
        resolveRuleHandlerTag('1-trojan-9.9.9.9-US', available),
        '1-trojan-2.2.2.2-US',
      );
      expect(
        resolveRuleHandlerTag('1-trojan-::9-US', available),
        '1-trojan-::2-US',
      );
      expect(
        resolveRuleHandlerTag('1-trojan-::9-US', ['1-trojan-2.2.2.2-US']),
        '1-trojan-2.2.2.2-US',
      );
      expect(resolveRuleHandlerTag('2-trojan-9.9.9.9-JP', available), isNull);
      expect(resolveRuleHandlerTag('garbage', available), isNull);
    });
  });

  test('only rules with entries and without matchAll are usable', () {
    final cidr = [
      Condition(dstCidrs: ['1.1.1.0/24']),
    ];
    expect(
      isUsableAdvancedRule(newAdvancedRule(cidrs: ['1.1.1.0/24'])),
      isTrue,
    );
    expect(isUsableAdvancedRule(RuleConfig(conditions: cidr)), isTrue);
    expect(isUsableAdvancedRule(RuleConfig()), isFalse);
    expect(
      isUsableAdvancedRule(RuleConfig(conditions: [Condition()])),
      isFalse,
    );
    expect(
      isUsableAdvancedRule(RuleConfig(domainTags: [gfw])),
      isFalse,
      reason: 'rule-level fields would be read instead of conditions',
    );
    expect(
      isUsableAdvancedRule(RuleConfig(matchAll: true, conditions: cidr)),
      isFalse,
    );
  });

  test('former lists become one rule each', () {
    final rules = rulesFromCustomLists(
      ModeCustomRoutingRules(
        proxyDomains: [DomainRule(type: Domain_Type.RootDomain, value: 'a')],
        directIps: ['10.0.0.0/8', '1.1.1.1/32'],
        directApps: [AppRule(type: AppId_Type.Exact, value: 'com.x')],
      ),
    );
    expect(
      rules.map((r) => (AdvancedRuleMatch.of(r), AdvancedRuleOutbound.of(r))),
      [
        (AdvancedRuleMatch.app, AdvancedRuleOutbound.direct),
        (AdvancedRuleMatch.domain, AdvancedRuleOutbound.proxy),
        (AdvancedRuleMatch.ip, AdvancedRuleOutbound.direct),
      ],
    );
    expect(rules.last.conditions.single.dstCidrs, ['10.0.0.0/8', '1.1.1.1/32']);
    expect(rulesFromCustomLists(ModeCustomRoutingRules()), isEmpty);
  });

  test('Android keeps exact direct apps as the bypass list', () {
    final lists = ModeCustomRoutingRules(
      proxyDomains: [DomainRule(type: Domain_Type.RootDomain, value: 'a')],
      directApps: [
        AppRule(type: AppId_Type.Exact, value: 'com.x', name: 'X'),
        AppRule(type: AppId_Type.Keyword, value: 'k'),
      ],
    );
    final rules = rulesFromCustomLists(
      lists,
      keepAppListOf: DefaultRouteMode.cn,
    );
    expect(
      rules.map((r) => (AdvancedRuleMatch.of(r), AdvancedRuleOutbound.of(r))),
      [
        (AdvancedRuleMatch.app, AdvancedRuleOutbound.direct),
        (AdvancedRuleMatch.domain, AdvancedRuleOutbound.proxy),
      ],
    );
    expect(rules.first.conditions.single.appIds.single.value, 'k');
    expect(_pkgs(androidAppList(DefaultRouteMode.cn, lists)), ['com.x']);

    // whitelist keeps the exact proxy apps instead, the rest become rules
    final white = ModeCustomRoutingRules(
      proxyApps: [AppRule(type: AppId_Type.Exact, value: 'in')],
      directApps: [AppRule(type: AppId_Type.Exact, value: 'out')],
    );
    final whiteRules = rulesFromCustomLists(
      white,
      keepAppListOf: DefaultRouteMode.whitelist,
    );
    expect(whiteRules.map(AdvancedRuleOutbound.of), [
      AdvancedRuleOutbound.direct,
    ]);
    expect(_pkgs(androidAppList(DefaultRouteMode.whitelist, white)), ['in']);
  });

  test('the Android app list: exact proxy apps in whitelist mode', () {
    final lists = ModeCustomRoutingRules(
      proxyApps: [
        AppRule(type: AppId_Type.Exact, value: 'in'),
        AppRule(type: AppId_Type.Keyword, value: 'k'),
      ],
      directApps: [AppRule(type: AppId_Type.Exact, value: 'out')],
    );
    expect(_pkgs(androidAppList(DefaultRouteMode.whitelist, lists)), ['in']);
    expect(_pkgs(androidAppList(DefaultRouteMode.cn, lists)), ['out']);
  });

  test('Android apps keep their name', () {
    final lists = ModeCustomRoutingRules(
      directApps: [AppRule(type: AppId_Type.Exact, value: 'com.x', name: 'X')],
    );
    final app = androidAppList(DefaultRouteMode.cn, lists).single;
    expect(app.name, 'X');
    final back = AndroidApp.fromJson(jsonDecode(jsonEncode(app.toJson())));
    expect((back.packageName, back.name), ('com.x', 'X'));
    expect(const AndroidApp(packageName: 'p').displayName, 'p');

    final merged = mergeAndroidApps(
      [app],
      [
        const AndroidApp(packageName: 'com.x', name: 'dup'),
        const AndroidApp(packageName: 'com.y', name: 'Y'),
      ],
    );
    expect(merged.map((e) => e.displayName), ['X', 'Y']);
  });

  test('user rules go after system rules and before built-in rules', () {
    final mine = newAdvancedRule(name: 'mine', cidrs: ['9.9.9.9/32']);
    for (final mode in DefaultRouteMode.values) {
      final names = mode
          .routerRules(advancedRules: [mine])
          .map((e) => e.ruleName)
          .toList();
      final idx = names.indexOf('mine');
      expect(idx, greaterThan(0), reason: mode.name);
      expect(names.take(idx), contains(ruleNameDnsReject));
      expect(names.take(idx), contains(ruleNameProxyDnsServerGoProxy));
      expect(names.skip(idx + 1), contains(ruleNameTorrentGoDirect));
      expect(
        names.skip(idx + 1),
        containsAll(mode.builtInRulesAfterAdvanced().map((e) => e.ruleName)),
      );
    }
  });

  test('rules survive the proto3 json storage format', () {
    final rule = newAdvancedRule(
      name: 'r',
      outbound: AdvancedRuleOutbound.handler,
      handlerTag: '1-trojan-1.1.1.1-US',
      domains: [Domain(type: Domain_Type.Regex, value: r'^a\.com$')],
    );
    final json = jsonDecode(jsonEncode(rule.toProto3Json()));
    final restored = RuleConfig()
      ..mergeFromProto3Json(json, ignoreUnknownFields: true);
    expect(restored, rule);
  });
}
