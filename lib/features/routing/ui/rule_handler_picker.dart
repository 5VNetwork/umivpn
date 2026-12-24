import 'package:country/country.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tm/advanced_routing_rules.dart';
import 'package:tm/fetch_result_provider.dart';
import 'package:umivpn/auth/auth_bloc.dart';
import 'package:umivpn/auth/user.dart';
import 'package:umivpn/l10n/app_localizations.dart';

/// A main handler of the fetch result that a rule can route to.
typedef RuleHandlerOption = ({
  String tag,
  String country,
  String title,
  String? subtitle,
});

/// The free plan cannot pin handlers, for rules or on the home screen.
bool canRouteToHandler(BuildContext context) =>
    context.read<AuthRepo>().user?.plan != SubscriptionPlan.free;

/// Handlers a rule can target, titled like the home screen's by-handler list
/// (e.g. `United States 1a`).
List<RuleHandlerOption> ruleHandlerOptions(
  BuildContext context,
  FetchResult? fetchResult,
) {
  if (fetchResult == null) {
    return const [];
  }
  final labels = fetchResult.mainHandlerShortLabels();
  return fetchResult.uniqueMainHandlers().map((h) {
    final kinds = mainHandlerKindLabels(baseTag: h.baseTag, address: h.address);
    final subtitle = [if (h.remark.isNotEmpty) h.remark, ...kinds].join(' · ');
    return (
      tag: h.tag,
      country: h.country,
      title: formatMainHandlerTitle(
        countryName: h.country.isEmpty
            ? ''
            : getLocalizedCountryName(context, h.country),
        serverId: h.serverId,
        shortLabel: labels[h.tag] ?? '?',
      ),
      subtitle: subtitle.isEmpty ? null : subtitle,
    );
  }).toList();
}

/// The option umi-go will use for a rule targeting [tag], or null when the
/// handler is gone (matching connections then fail).
RuleHandlerOption? resolveRuleHandlerOption(
  BuildContext context,
  FetchResult? fetchResult,
  String tag,
) {
  final options = ruleHandlerOptions(context, fetchResult);
  final resolved = resolveRuleHandlerTag(tag, options.map((e) => e.tag));
  if (resolved == null) {
    return null;
  }
  return options.firstWhere((e) => e.tag == resolved);
}

/// Returns the chosen handler tag, or null if the user went back.
Future<String?> showRuleHandlerPicker(
  BuildContext context, {
  String selected = '',
}) {
  return Navigator.of(context).push<String>(
    CupertinoPageRoute(builder: (_) => _RuleHandlerPickerPage(selected)),
  );
}

class _RuleHandlerPickerPage extends StatelessWidget {
  const _RuleHandlerPickerPage(this.selected);
  final String selected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final fetchResult = context.watch<FetchResultProvider>().fetchResult;
    final options = ruleHandlerOptions(context, fetchResult);
    final current = resolveRuleHandlerTag(selected, options.map((e) => e.tag));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.chooseNode)),
      body: SafeArea(
        child: options.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(l10n.noRuleNodes, textAlign: TextAlign.center),
                ),
              )
            : ListView.builder(
                itemCount: options.length,
                itemBuilder: (context, i) {
                  final o = options[i];
                  return ListTile(
                    leading: o.country.isEmpty
                        ? const Icon(Icons.hub_outlined, size: 28)
                        : getCountryIcon(o.country, height: 28, width: 28),
                    title: Text(o.title),
                    subtitle: o.subtitle == null ? null : Text(o.subtitle!),
                    trailing: o.tag == current
                        ? Icon(
                            Icons.check_rounded,
                            color: Theme.of(context).colorScheme.primary,
                          )
                        : null,
                    onTap: () => Navigator.of(context).pop(o.tag),
                  );
                },
              ),
      ),
    );
  }
}
