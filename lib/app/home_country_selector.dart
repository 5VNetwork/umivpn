part of 'home.dart';

class Selector extends StatelessWidget {
  const Selector({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {
        final byHandlerEnabled =
            context.read<AuthRepo>().user?.plan != SubscriptionPlan.free;
        final choice = context.read<ChoiceCubit>().state;
        final initialTab = byHandlerEnabled && choice.handlerTag.isNotEmpty
            ? 2
            : choice.serverId != 0
            ? 1
            : 0;
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: colorScheme.surface,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (ctx) => ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(ctx).size.height * 0.9,
            ),
            child: _LocationSheet(
              initialTabIndex: initialTab,
              byHandlerEnabled: byHandlerEnabled,
            ),
          ),
        );
      },
      child: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: colorScheme.brightness == Brightness.dark
              ? colorScheme.surfaceOverlayLight
              : colorScheme.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: colorScheme.borderLight),
        ),
        // Choice alone is not enough: handler/server labels need FetchResult
        // (loaded async on restart). Rebuild when either changes.
        child: Consumer<FetchResultProvider>(
          builder: (context, _, __) {
            return BlocBuilder<ChoiceCubit, Choice>(
              buildWhen: (previous, current) =>
                  previous.country != current.country ||
                  previous.serverId != current.serverId ||
                  previous.handlerTag != current.handlerTag,
              builder: (ctx, state) {
                final country = _displayCountry(ctx, state);
                return Row(
                  children: [
                    getCountryIcon(country, height: 28, width: 28),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.currentLocation,
                            style: TextStyle(
                              color: colorScheme.onSurface.withOpacity(0.70),
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 2),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              _getSelectionLabel(context, state),
                              maxLines: 1,
                              style: TextStyle(
                                color: colorScheme.onSurface,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  String _displayCountry(BuildContext context, Choice state) {
    if (state.handlerTag.isNotEmpty) {
      final result = context.read<FetchResultProvider>().fetchResult;
      if (result != null) {
        for (final h in result.uniqueMainHandlers()) {
          if (h.tag == state.handlerTag) {
            return h.country;
          }
        }
      }
      return '';
    }
    if (state.serverId != 0) {
      final result = context.read<FetchResultProvider>().fetchResult;
      if (result != null) {
        for (final s in result.uniqueServers()) {
          if (s.serverId == state.serverId) {
            return s.country;
          }
        }
      }
      return '';
    }
    return state.country;
  }

  String _getSelectionLabel(BuildContext context, Choice state) {
    final l10n = AppLocalizations.of(context)!;
    final isFree =
        context.read<AuthRepo>().user?.plan == SubscriptionPlan.free;
    if (state.handlerTag.isNotEmpty) {
      final result = context.read<FetchResultProvider>().fetchResult;
      if (result != null) {
        final labels = result.mainHandlerShortLabels();
        for (final h in result.uniqueMainHandlers()) {
          if (h.tag == state.handlerTag) {
            final countryName = h.country.isEmpty
                ? ''
                : getLocalizedCountryName(context, h.country);
            final letter = labels[h.tag] ?? '?';
            final prefix = countryName.isEmpty
                ? '${h.serverId}'
                : isFree
                    ? '$countryName ${h.serverId}'
                    : '$countryName · ${h.serverId}';
            return '$prefix · $letter';
          }
        }
      }
      return l10n.byHandler;
    }
    if (state.serverId != 0) {
      final country = _displayCountry(context, state);
      final countryName = country.isEmpty
          ? ''
          : getLocalizedCountryName(context, country);
      if (countryName.isEmpty) {
        return '${l10n.server} ${state.serverId}';
      }
      return isFree
          ? '$countryName ${state.serverId}'
          : '$countryName · ${state.serverId}';
    }
    if (state.country.isEmpty) {
      return l10n.auto;
    }
    return getLocalizedCountryName(context, state.country);
  }
}

class _LocationSheet extends StatefulWidget {
  const _LocationSheet({
    required this.initialTabIndex,
    required this.byHandlerEnabled,
  });

  final int initialTabIndex;
  final bool byHandlerEnabled;

  @override
  State<_LocationSheet> createState() => _LocationSheetState();
}

enum _LocationSortMode { none, speed, ping }

class _LocationSheetState extends State<_LocationSheet>
    with SingleTickerProviderStateMixin {
  static const _sortModeKey = 'locationSortMode';
  static const _sortBySpeedKey = 'locationSortBySpeed';
  static const _speedTestInfoDismissedKey = 'speedTestInfoDismissed';

  late final TabController _tabController;
  final _countryTabKey = GlobalKey<_CountryTabState>();
  final _serverTabKey = GlobalKey<_ServerTabState>();
  final _handlerTabKey = GlobalKey<_HandlerTabState>();
  List<String> _recentlyUsedCountries = [];
  SharedPreferences? _pref;
  bool _fetchOnce = false;
  bool _testingAllLatency = false;
  bool _testingAllSpeed = false;
  bool _showSpeedTestInfoBanner = false;
  _LocationSortMode _sortMode = _LocationSortMode.none;
  final Set<String> _testingCountries = {};
  final Set<int> _testingServers = {};
  final Set<String> _testingHandlers = {};

  int get _tabCount => widget.byHandlerEnabled ? 3 : 2;

  int _tabForChoice(Choice choice) {
    if (widget.byHandlerEnabled && choice.handlerTag.isNotEmpty) return 2;
    if (choice.serverId != 0) return 1;
    return 0;
  }

  Future<void> _jumpToSelected() async {
    final choice = context.read<ChoiceCubit>().state;
    final targetTab = _tabForChoice(choice).clamp(0, _tabCount - 1);
    if (_tabController.index != targetTab) {
      _tabController.animateTo(targetTab);
      await Future<void>.delayed(kTabScrollDuration);
      if (!mounted) return;
    }
    // Wait until the target tab has laid out its selected tile.
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    switch (targetTab) {
      case 0:
        await _countryTabKey.currentState?.scrollToSelected();
      case 1:
        await _serverTabKey.currentState?.scrollToSelected();
      case 2:
        await _handlerTabKey.currentState?.scrollToSelected();
    }
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: _tabCount,
      vsync: this,
      initialIndex: widget.initialTabIndex.clamp(0, _tabCount - 1),
    );
    _loadPrefs(context.read<SharedPreferences>());
    HandlerResultsStore.instance.reload();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadPrefs(SharedPreferences pref) {
    _pref = pref;
    _recentlyUsedCountries = pref.getStringList('recentlyUsedCountries') ?? [];
    final stored = pref.getString(_sortModeKey);
    if (stored != null) {
      _sortMode = _LocationSortMode.values.firstWhere(
        (m) => m.name == stored,
        orElse: () => _LocationSortMode.none,
      );
    } else if (pref.getBool(_sortBySpeedKey) ?? false) {
      _sortMode = _LocationSortMode.speed;
    }
  }

  Future<void> _toggleSortMode(_LocationSortMode mode) async {
    final next = _sortMode == mode ? _LocationSortMode.none : mode;
    setState(() => _sortMode = next);
    await _pref?.setString(_sortModeKey, next.name);
  }

  Future<void> _saveRecentlyUsedCountries() async {
    if (_pref != null) {
      await _pref!.setStringList(
        'recentlyUsedCountries',
        _recentlyUsedCountries,
      );
    }
  }

  void _rememberCountry(String country) {
    if (country.isEmpty) return;
    if (!_recentlyUsedCountries.contains(country)) {
      _recentlyUsedCountries.insert(0, country);
    } else {
      _recentlyUsedCountries.remove(country);
      _recentlyUsedCountries.insert(0, country);
    }
    if (_recentlyUsedCountries.length > 10) {
      _recentlyUsedCountries = _recentlyUsedCountries.take(10).toList();
    }
    _saveRecentlyUsedCountries();
  }

  Future<String?> _readFetchResultJson() async {
    return context.read<FetchResultProvider>().readFetchResultJson();
  }

  int _sortSpeedForCountry(String country) =>
      HandlerResultsStore.instance.forCountry(country).speed;

  int _sortPingForCountry(String country) =>
      HandlerResultsStore.instance.forCountry(country).ping;

  int _sortSpeedForServer(int serverId) =>
      HandlerResultsStore.instance.forServer(serverId).speed;

  int _sortPingForServer(int serverId) =>
      HandlerResultsStore.instance.forServer(serverId).ping;

  int _sortSpeedForHandler(String tag) =>
      HandlerResultsStore.instance.forTag(tag).speed;

  int _sortPingForHandler(String tag) =>
      HandlerResultsStore.instance.forTag(tag).ping;

  Future<void> _runLatencyTest() async {
    if (_testingAllLatency) return;
    final fetchResultJson = await _readFetchResultJson();
    if (fetchResultJson == null || fetchResultJson.isEmpty) return;
    setState(() => _testingAllLatency = true);
    try {
      final runner = HandlerTestRunner(
        api: context.read<XApiClient>(),
        useRtt: context.read<SharedPreferences>().useRttPing,
      );
      await runner.testUsableAll(fetchResultJson);
    } on StateError catch (e) {
      logger.w('latency test skipped', error: e);
      if (mounted) snack(e.message);
    } catch (e) {
      logger.e('latency test failed', error: e);
      if (mounted) snack(e.toString());
    } finally {
      if (mounted) setState(() => _testingAllLatency = false);
    }
  }

  void _dismissSpeedTestInfoBanner() {
    setState(() => _showSpeedTestInfoBanner = false);
    _pref?.setBool(_speedTestInfoDismissedKey, true);
  }

  Future<void> _runSpeedTest() async {
    if (_testingAllSpeed) return;
    if (!(_pref?.getBool(_speedTestInfoDismissedKey) ?? false)) {
      setState(() => _showSpeedTestInfoBanner = true);
    }
    final fetchResultJson = await _readFetchResultJson();
    if (fetchResultJson == null || fetchResultJson.isEmpty) return;
    setState(() => _testingAllSpeed = true);
    try {
      final runner = HandlerTestRunner(
        api: context.read<XApiClient>(),
        useRtt: context.read<SharedPreferences>().useRttPing,
      );
      await runner.testSpeedAll(fetchResultJson);
      if (!mounted) return;
      // Push fresh speeds into the live core so selector re-picks the best.
      await context.read<XController>().applyHandlerResults();
    } on StateError catch (e) {
      logger.w('speed test skipped', error: e);
      if (mounted) snack(e.message);
    } catch (e) {
      logger.e('speed test failed', error: e);
      if (mounted) snack(e.toString());
    } finally {
      if (mounted) setState(() => _testingAllSpeed = false);
    }
  }

  Future<void> _runCountryTest(String country) async {
    if (country.isEmpty || _testingCountries.contains(country)) return;
    final fetchResultJson = await _readFetchResultJson();
    if (fetchResultJson == null || fetchResultJson.isEmpty) return;
    setState(() => _testingCountries.add(country));
    try {
      final runner = HandlerTestRunner(
        api: context.read<XApiClient>(),
        useRtt: context.read<SharedPreferences>().useRttPing,
      );
      // Clear ping+speed once so the UI does not flash old values between phases.
      await HandlerResultsStore.instance.clearResults(country: country);
      await runner.testUsableAll(
        fetchResultJson,
        country: country,
        clear: false,
      );
      if (!mounted) return;
      await runner.testSpeedAll(
        fetchResultJson,
        country: country,
        clear: false,
      );
    } on StateError catch (e) {
      logger.w('country test skipped', error: e);
      if (mounted) snack(e.message);
    } catch (e) {
      logger.e('country test failed', error: e);
      if (mounted) snack(e.toString());
    } finally {
      if (mounted) setState(() => _testingCountries.remove(country));
    }
  }

  Future<void> _runServerTest(int serverId) async {
    if (serverId == 0 || _testingServers.contains(serverId)) return;
    final fetchResultJson = await _readFetchResultJson();
    if (fetchResultJson == null || fetchResultJson.isEmpty) return;
    setState(() => _testingServers.add(serverId));
    try {
      final runner = HandlerTestRunner(
        api: context.read<XApiClient>(),
        useRtt: context.read<SharedPreferences>().useRttPing,
      );
      await HandlerResultsStore.instance.clearResults(serverId: serverId);
      await runner.testUsableAll(
        fetchResultJson,
        serverId: serverId,
        clear: false,
      );
      if (!mounted) return;
      await runner.testSpeedAll(
        fetchResultJson,
        serverId: serverId,
        clear: false,
      );
    } on StateError catch (e) {
      logger.w('server test skipped', error: e);
      if (mounted) snack(e.message);
    } catch (e) {
      logger.e('server test failed', error: e);
      if (mounted) snack(e.toString());
    } finally {
      if (mounted) setState(() => _testingServers.remove(serverId));
    }
  }

  Future<void> _runHandlerTest(String tag, int serverId) async {
    if (tag.isEmpty || _testingHandlers.contains(tag)) return;
    // Reuse server-scoped tests; metrics for [tag] update from the stream.
    if (serverId == 0 || _testingServers.contains(serverId)) return;
    final fetchResultJson = await _readFetchResultJson();
    if (fetchResultJson == null || fetchResultJson.isEmpty) return;
    setState(() {
      _testingHandlers.add(tag);
      _testingServers.add(serverId);
    });
    try {
      final runner = HandlerTestRunner(
        api: context.read<XApiClient>(),
        useRtt: context.read<SharedPreferences>().useRttPing,
      );
      await HandlerResultsStore.instance.clearResults(serverId: serverId);
      await runner.testUsableAll(
        fetchResultJson,
        serverId: serverId,
        clear: false,
      );
      if (!mounted) return;
      await runner.testSpeedAll(
        fetchResultJson,
        serverId: serverId,
        clear: false,
      );
    } on StateError catch (e) {
      logger.w('handler test skipped', error: e);
      if (mounted) snack(e.message);
    } catch (e) {
      logger.e('handler test failed', error: e);
      if (mounted) snack(e.toString());
    } finally {
      if (mounted) {
        setState(() {
          _testingHandlers.remove(tag);
          _testingServers.remove(serverId);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final choice = context.read<ChoiceCubit>().state;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                tooltip: l10n.statusTest,
                onPressed: _testingAllLatency ? null : _runLatencyTest,
                icon: _testingAllLatency
                    ? SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colorScheme.primary,
                        ),
                      )
                    : const Icon(Icons.timer_outlined),
              ),
              const SizedBox(width: 2),
              IconButton(
                tooltip: l10n.speedTest,
                onPressed: _testingAllSpeed ? null : _runSpeedTest,
                icon: _testingAllSpeed
                    ? SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colorScheme.primary,
                        ),
                      )
                    : const Icon(Icons.speed_rounded),
              ),
              const SizedBox(width: 4),
              _LocationSortButton(
                label: l10n.latency,
                active: _sortMode == _LocationSortMode.ping,
                onPressed: () => _toggleSortMode(_LocationSortMode.ping),
              ),
              const SizedBox(width: 12),
              _LocationSortButton(
                label: l10n.speed,
                active: _sortMode == _LocationSortMode.speed,
                onPressed: () => _toggleSortMode(_LocationSortMode.speed),
              ),
              SizedBox(width: 10,),
              IconButton(
                tooltip: l10n.jumpToSelected,
                onPressed: _jumpToSelected,
                icon: const Icon(Icons.my_location_outlined),
              ),
              const Spacer(),
              StatefulBuilder(
                builder: (ctx, setState) {
                  if (_fetchOnce) {
                    return const SizedBox.shrink();
                  }
                  return IconButton(
                    tooltip: l10n.dataRefresh,
                    onPressed: () {
                      setState(() {
                        _fetchOnce = true;
                      });
                      context.read<FetchResultProvider>().fetch(
                        reason: 'refresh',
                      );
                    },
                    icon: const Icon(Icons.refresh_rounded),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          TabBar(
            controller: _tabController,
            labelColor: colorScheme.primary,
            unselectedLabelColor: colorScheme.onSurface.withOpacity(0.60),
            indicatorColor: colorScheme.primary,
            tabs: [
              Tab(text: l10n.byArea),
              Tab(text: l10n.byServer),
              if (widget.byHandlerEnabled) Tab(text: l10n.byHandler),
            ],
          ),
          const SizedBox(height: 8),
          if (_showSpeedTestInfoBanner)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.info_outline_rounded,
                      size: 18,
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.speedTestInfo,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: MaterialLocalizations.of(context)
                        .closeButtonTooltip,
                    visualDensity: VisualDensity.compact,
                    iconSize: 18,
                    onPressed: _dismissSpeedTestInfoBanner,
                    icon: Icon(
                      Icons.close_rounded,
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          Flexible(
            child: ListenableBuilder(
              listenable: HandlerResultsStore.instance,
              builder: (context, _) {
                return Consumer<FetchResultProvider>(
                  builder: (ctx, p, child) {
                    if (p.fetching) {
                      return const SizedBox(
                        height: 100,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    } else if (p.fetchError != null) {
                      return Center(
                        child: Column(
                          children: [
                            Text(
                              p.fetchError!,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.error.withOpacity(0.70),
                              ),
                            ),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: () async {
                                p.makeSureFetchResult();
                              },
                              child: Text(l10n.retry),
                            ),
                          ],
                        ),
                      );
                    } else if (p.fetchResult != null) {
                      final selectingByPin = choice.serverId != 0 ||
                          (widget.byHandlerEnabled &&
                              choice.handlerTag.isNotEmpty);
                      final countryTab = _CountryTab(
                        key: _countryTabKey,
                        fetchResult: p.fetchResult!,
                        currentCountry: choice.country,
                        selectingByServer: selectingByPin,
                        recentlyUsedCountries: _recentlyUsedCountries,
                        onRememberCountry: _rememberCountry,
                        sortMode: _sortMode,
                        testingCountries: _testingCountries,
                        sortSpeedFor: _sortSpeedForCountry,
                        sortPingFor: _sortPingForCountry,
                        onTest: _runCountryTest,
                      );
                      final serverTab = _ServerTab(
                        key: _serverTabKey,
                        fetchResult: p.fetchResult!,
                        currentServerId: choice.handlerTag.isNotEmpty
                            ? 0
                            : choice.serverId,
                        sortMode: _sortMode,
                        testingServers: _testingServers,
                        sortSpeedFor: _sortSpeedForServer,
                        sortPingFor: _sortPingForServer,
                        onTest: _runServerTest,
                      );
                      return TabBarView(
                        controller: _tabController,
                        children: [
                          countryTab,
                          serverTab,
                          if (widget.byHandlerEnabled)
                            _HandlerTab(
                              key: _handlerTabKey,
                              fetchResult: p.fetchResult!,
                              currentHandlerTag: choice.handlerTag,
                              sortMode: _sortMode,
                              testingHandlers: _testingHandlers,
                              sortSpeedFor: _sortSpeedForHandler,
                              sortPingFor: _sortPingForHandler,
                              onTest: _runHandlerTest,
                            ),
                        ],
                      );
                    } else {
                      logger.e('This should not happen');
                      return Center(
                        child: Column(
                          children: [
                            ElevatedButton(
                              onPressed: () async {
                                p.makeSureFetchResult();
                              },
                              child: const Text('Fetch'),
                            ),
                          ],
                        ),
                      );
                    }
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

int _comparePingAsc(int a, int b) {
  // Unknown (≤0) sorts last; otherwise lower ping first.
  final ra = a <= 0 ? 1 << 30 : a;
  final rb = b <= 0 ? 1 << 30 : b;
  return ra.compareTo(rb);
}

/// Scroll helpers for location-sheet lists.
///
/// Tabs use [SingleChildScrollView] + [Column] (not [ListView]) so every tile
/// is laid out and [Scrollable.ensureVisible] can reach off-screen selections.
mixin _ScrollToSelectedMixin<T extends StatefulWidget> on State<T> {
  final scrollController = ScrollController();
  final currentKey = GlobalKey();

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  Future<void> scrollToSelected() async {
    Future<void> ensure() async {
      final ctx = currentKey.currentContext;
      if (ctx == null) return;
      await Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        alignment: 0.2,
      );
    }

    if (currentKey.currentContext != null) {
      await ensure();
      return;
    }
    // Tab may have just mounted after a tab switch.
    await WidgetsBinding.instance.endOfFrame;
    if (mounted) await ensure();
  }
}

class _CountryTab extends StatefulWidget {
  const _CountryTab({
    super.key,
    required this.fetchResult,
    required this.currentCountry,
    required this.selectingByServer,
    required this.recentlyUsedCountries,
    required this.onRememberCountry,
    required this.sortMode,
    required this.testingCountries,
    required this.sortSpeedFor,
    required this.sortPingFor,
    required this.onTest,
  });

  final FetchResult fetchResult;
  final String currentCountry;
  final bool selectingByServer;
  final List<String> recentlyUsedCountries;
  final void Function(String country) onRememberCountry;
  final _LocationSortMode sortMode;
  final Set<String> testingCountries;
  final int Function(String country) sortSpeedFor;
  final int Function(String country) sortPingFor;
  final void Function(String country) onTest;

  @override
  State<_CountryTab> createState() => _CountryTabState();
}

class _CountryTabState extends State<_CountryTab>
    with _ScrollToSelectedMixin<_CountryTab> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final mainCountries = widget.fetchResult.mains.map((e) => e.country);
    final fallbackCountries =
        widget.fetchResult.fallbacks.map((e) => e.country);
    final allCountries = [...mainCountries, ...fallbackCountries];
    final allCountriesSet = allCountries.toSet();
    bool currentCountryIsUnselectable = false;
    if (!widget.selectingByServer &&
        widget.currentCountry.isNotEmpty &&
        !allCountriesSet.contains(widget.currentCountry)) {
      allCountriesSet.add(widget.currentCountry);
      currentCountryIsUnselectable = true;
    }
    final sortedCountries = allCountriesSet.toList();
    if (widget.sortMode == _LocationSortMode.speed) {
      sortedCountries.sort((a, b) {
        final speedA = widget.sortSpeedFor(a);
        final speedB = widget.sortSpeedFor(b);
        if (speedA != speedB) return speedB.compareTo(speedA);
        return getLocalizedCountryName(
          context,
          a,
        ).compareTo(getLocalizedCountryName(context, b));
      });
    } else if (widget.sortMode == _LocationSortMode.ping) {
      sortedCountries.sort((a, b) {
        final cmp =
            _comparePingAsc(widget.sortPingFor(a), widget.sortPingFor(b));
        if (cmp != 0) return cmp;
        return getLocalizedCountryName(
          context,
          a,
        ).compareTo(getLocalizedCountryName(context, b));
      });
    } else {
      sortedCountries.sort((a, b) {
        if (widget.recentlyUsedCountries.contains(a)) {
          return -1;
        }
        if (widget.recentlyUsedCountries.contains(b)) {
          return 1;
        }
        return 0;
      });
    }

    return SingleChildScrollView(
      controller: scrollController,
      child: Column(
        children: [
          for (var index = 0; index < sortedCountries.length + 1; index++)
            _buildCountryTile(
              context: context,
              colorScheme: colorScheme,
              index: index,
              country: index == 0 ? '' : sortedCountries[index - 1],
              currentCountryIsUnselectable: currentCountryIsUnselectable,
            ),
        ],
      ),
    );
  }

  Widget _buildCountryTile({
    required BuildContext context,
    required ColorScheme colorScheme,
    required int index,
    required String country,
    required bool currentCountryIsUnselectable,
  }) {
    final isCurrent =
        !widget.selectingByServer && country == widget.currentCountry;
    final title = index == 0
        ? AppLocalizations.of(context)!.auto
        : getLocalizedCountryName(context, country);
    final icon = index == 0
        ? Icon(Icons.language, size: 28, color: colorScheme.onSurface)
        : getCountryIcon(country, height: 28, width: 28);
    final currentUnavailable =
        index > 0 && isCurrent && currentCountryIsUnselectable;

    return _SelectionTile(
      key: isCurrent ? currentKey : null,
      isCurrent: isCurrent,
      currentUnavailable: currentUnavailable,
      icon: icon,
      title: title,
      metrics: index == 0
          ? null
          : HandlerResultsStore.instance.forCountry(country),
      sortMode: widget.sortMode,
      testing: index > 0 && widget.testingCountries.contains(country),
      onTest: index == 0 ? null : () => widget.onTest(country),
      onTap: currentUnavailable
          ? null
          : () {
              if (!isCurrent || widget.selectingByServer) {
                widget.onRememberCountry(country);
                final cubit = context.read<ChoiceCubit>();
                _closeSheetThen(context, () => cubit.changeCountry(country));
              } else {
                _closeSheetThen(context, null);
              }
            },
    );
  }
}

class _ServerTab extends StatefulWidget {
  const _ServerTab({
    super.key,
    required this.fetchResult,
    required this.currentServerId,
    required this.sortMode,
    required this.testingServers,
    required this.sortSpeedFor,
    required this.sortPingFor,
    required this.onTest,
  });

  final FetchResult fetchResult;
  final int currentServerId;
  final _LocationSortMode sortMode;
  final Set<int> testingServers;
  final int Function(int serverId) sortSpeedFor;
  final int Function(int serverId) sortPingFor;
  final void Function(int serverId) onTest;

  @override
  State<_ServerTab> createState() => _ServerTabState();
}

class _ServerTabState extends State<_ServerTab>
    with _ScrollToSelectedMixin<_ServerTab> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final servers = widget.fetchResult.uniqueServers();
    final currentUnavailable =
        widget.currentServerId != 0 &&
        !servers.any((s) => s.serverId == widget.currentServerId);

    var items = <({int serverId, String country, String remark})>[
      if (currentUnavailable)
        (serverId: widget.currentServerId, country: '', remark: ''),
      ...servers,
    ];

    if (widget.sortMode == _LocationSortMode.speed ||
        widget.sortMode == _LocationSortMode.ping) {
      final pinned = currentUnavailable
          ? items.take(1).toList()
          : <({int serverId, String country, String remark})>[];
      final rest = currentUnavailable ? items.skip(1).toList() : items;
      rest.sort((a, b) {
        if (widget.sortMode == _LocationSortMode.speed) {
          final speedA = widget.sortSpeedFor(a.serverId);
          final speedB = widget.sortSpeedFor(b.serverId);
          if (speedA != speedB) return speedB.compareTo(speedA);
        } else {
          final cmp = _comparePingAsc(
            widget.sortPingFor(a.serverId),
            widget.sortPingFor(b.serverId),
          );
          if (cmp != 0) return cmp;
        }
        return a.serverId.compareTo(b.serverId);
      });
      items = [...pinned, ...rest];
    }

    if (items.isEmpty) {
      return Center(
        child: Text(
          l10n.noServersMessage,
          textAlign: TextAlign.center,
          style: TextStyle(color: colorScheme.onSurface.withOpacity(0.70)),
        ),
      );
    }

    return SingleChildScrollView(
      controller: scrollController,
      child: Column(
        children: [
          for (final server in items)
            _buildServerTile(
              context: context,
              colorScheme: colorScheme,
              l10n: l10n,
              server: server,
              currentUnavailable: currentUnavailable,
            ),
        ],
      ),
    );
  }

  Widget _buildServerTile({
    required BuildContext context,
    required ColorScheme colorScheme,
    required AppLocalizations l10n,
    required ({int serverId, String country, String remark}) server,
    required bool currentUnavailable,
  }) {
    final isCurrent = server.serverId == widget.currentServerId;
    final unavailable = isCurrent && currentUnavailable;
    final countryName = server.country.isEmpty
        ? ''
        : getLocalizedCountryName(context, server.country);
    final title = countryName.isEmpty
        ? '${l10n.server} ${server.serverId}'
        : '$countryName · ${server.serverId}';

    return _SelectionTile(
      key: isCurrent ? currentKey : null,
      isCurrent: isCurrent,
      currentUnavailable: unavailable,
      icon: server.country.isEmpty
          ? Icon(Icons.dns_outlined, size: 28, color: colorScheme.onSurface)
          : getCountryIcon(server.country, height: 28, width: 28),
      title: title,
      subtitle: server.remark.isEmpty ? null : server.remark,
      metrics: HandlerResultsStore.instance.forServer(server.serverId),
      sortMode: widget.sortMode,
      testing: widget.testingServers.contains(server.serverId),
      onTest: unavailable ? null : () => widget.onTest(server.serverId),
      onTap: unavailable
          ? null
          : () {
              final cubit = context.read<ChoiceCubit>();
              _closeSheetThen(
                context,
                isCurrent ? null : () => cubit.changeServerId(server.serverId),
              );
            },
    );
  }
}

class _HandlerTab extends StatefulWidget {
  const _HandlerTab({
    super.key,
    required this.fetchResult,
    required this.currentHandlerTag,
    required this.sortMode,
    required this.testingHandlers,
    required this.sortSpeedFor,
    required this.sortPingFor,
    required this.onTest,
  });

  final FetchResult fetchResult;
  final String currentHandlerTag;
  final _LocationSortMode sortMode;
  final Set<String> testingHandlers;
  final int Function(String tag) sortSpeedFor;
  final int Function(String tag) sortPingFor;
  final void Function(String tag, int serverId) onTest;

  @override
  State<_HandlerTab> createState() => _HandlerTabState();
}

class _HandlerTabState extends State<_HandlerTab>
    with _ScrollToSelectedMixin<_HandlerTab> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final handlers = widget.fetchResult.uniqueMainHandlers();
    final shortLabels = widget.fetchResult.mainHandlerShortLabels();
    final currentUnavailable = widget.currentHandlerTag.isNotEmpty &&
        !handlers.any((h) => h.tag == widget.currentHandlerTag);

    var items = <
        ({
          String tag,
          int serverId,
          String country,
          String shortLabel,
          List<String> kindLabels,
          String remark,
        })>[
      if (currentUnavailable)
        (
          tag: widget.currentHandlerTag,
          serverId: 0,
          country: '',
          shortLabel: '?',
          kindLabels: const <String>[],
          remark: '',
        ),
      ...handlers.map(
        (h) => (
          tag: h.tag,
          serverId: h.serverId,
          country: h.country,
          shortLabel: shortLabels[h.tag] ?? '?',
          kindLabels: mainHandlerKindLabels(
            baseTag: h.baseTag,
            address: h.address,
          ),
          remark: h.remark,
        ),
      ),
    ];

    if (widget.sortMode == _LocationSortMode.speed ||
        widget.sortMode == _LocationSortMode.ping) {
      final pinned = currentUnavailable
          ? items.take(1).toList()
          : <
              ({
                String tag,
                int serverId,
                String country,
                String shortLabel,
                List<String> kindLabels,
                String remark,
              })>[];
      final rest = currentUnavailable ? items.skip(1).toList() : items;
      rest.sort((a, b) {
        if (widget.sortMode == _LocationSortMode.speed) {
          final speedA = widget.sortSpeedFor(a.tag);
          final speedB = widget.sortSpeedFor(b.tag);
          if (speedA != speedB) return speedB.compareTo(speedA);
        } else {
          final cmp = _comparePingAsc(
            widget.sortPingFor(a.tag),
            widget.sortPingFor(b.tag),
          );
          if (cmp != 0) return cmp;
        }
        return a.shortLabel.compareTo(b.shortLabel);
      });
      items = [...pinned, ...rest];
    }

    if (items.isEmpty) {
      return Center(
        child: Text(
          l10n.noHandlersMessage,
          textAlign: TextAlign.center,
          style: TextStyle(color: colorScheme.onSurface.withOpacity(0.70)),
        ),
      );
    }

    return SingleChildScrollView(
      controller: scrollController,
      child: Column(
        children: [
          for (final handler in items)
            _buildHandlerTile(
              context: context,
              colorScheme: colorScheme,
              handler: handler,
              currentUnavailable: currentUnavailable,
            ),
        ],
      ),
    );
  }

  Widget _buildHandlerTile({
    required BuildContext context,
    required ColorScheme colorScheme,
    required ({
      String tag,
      int serverId,
      String country,
      String shortLabel,
      List<String> kindLabels,
      String remark,
    }) handler,
    required bool currentUnavailable,
  }) {
    final isCurrent = handler.tag == widget.currentHandlerTag;
    final unavailable = isCurrent && currentUnavailable;
    final countryName = handler.country.isEmpty
        ? ''
        : getLocalizedCountryName(context, handler.country);
    final title = formatMainHandlerTitle(
      countryName: countryName,
      serverId: handler.serverId,
      shortLabel: handler.shortLabel,
    );
    final subtitleParts = <String>[
      if (handler.remark.isNotEmpty) handler.remark,
      if (handler.kindLabels.isNotEmpty) handler.kindLabels.join(' · '),
    ];
    final subtitle = subtitleParts.isEmpty ? null : subtitleParts.join(' · ');

    return _SelectionTile(
      key: isCurrent ? currentKey : null,
      isCurrent: isCurrent,
      currentUnavailable: unavailable,
      icon: handler.country.isEmpty
          ? Icon(Icons.hub_outlined, size: 28, color: colorScheme.onSurface)
          : getCountryIcon(handler.country, height: 28, width: 28),
      title: title,
      subtitle: subtitle,
      metrics: HandlerResultsStore.instance.forTag(handler.tag),
      sortMode: widget.sortMode,
      testing: widget.testingHandlers.contains(handler.tag),
      onTest: unavailable
          ? null
          : () => widget.onTest(handler.tag, handler.serverId),
      onTap: unavailable
          ? null
          : () {
              final cubit = context.read<ChoiceCubit>();
              _closeSheetThen(
                context,
                isCurrent ? null : () => cubit.changeHandlerTag(handler.tag),
              );
            },
    );
  }
}

/// Closes the location sheet, then starts [change] without waiting for it.
///
/// It closes the sheet only while the sheet is the top route. A second tap
/// during the closing animation would otherwise pop the home route too,
/// which leaves a black screen.
void _closeSheetThen(BuildContext context, Future<void> Function()? change) {
  final route = ModalRoute.of(context);
  if (route == null || !route.isCurrent) return;
  Navigator.pop(context);
  if (change != null) unawaited(change());
}

class _SelectionTile extends StatelessWidget {
  const _SelectionTile({
    super.key,
    required this.isCurrent,
    required this.currentUnavailable,
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.metrics,
    this.sortMode = _LocationSortMode.none,
    this.onTest,
    this.testing = false,
  });

  final bool isCurrent;
  final bool currentUnavailable;
  final Widget icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final AggregatedHandlerMetrics? metrics;
  final _LocationSortMode sortMode;
  final VoidCallback? onTest;
  final bool testing;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Opacity(
      opacity: currentUnavailable ? 0.5 : 1.0,
      child: ListTile(
        contentPadding: const EdgeInsets.only(left: 16, right: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        tileColor: isCurrent
            ? colorScheme.primary.withOpacity(0.15)
            : null,
        leading: Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isCurrent
                ? colorScheme.primary.withOpacity(0.2)
                : colorScheme.surfaceOverlay,
            shape: BoxShape.circle,
          ),
          child: icon,
        ),
        subtitle: currentUnavailable
            ? Text(
                l10n.currentLocationUnavailable,
                style: TextStyle(
                  color: colorScheme.error.withOpacity(0.70),
                  fontSize: 12,
                ),
              )
            : subtitle == null
            ? null
            : Text(
                subtitle!,
                style: TextStyle(
                  color: colorScheme.onSurface.withOpacity(0.60),
                  fontSize: 12,
                ),
              ),
        title: Text(
          title,
          style: TextStyle(
            color: isCurrent ? colorScheme.primary : colorScheme.onSurface,
            fontWeight: isCurrent ? FontWeight.w700 : FontWeight.normal,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (metrics != null)
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: _HandlerMetricsTrailing(
                  metrics: metrics!,
                  sortMode: sortMode,
                ),
              ),
            if (onTest != null)
              IconButton(
                tooltip: '${l10n.statusTest} · ${l10n.speedTest}',
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 36,
                  minHeight: 36,
                ),
                visualDensity: VisualDensity.compact,
                onPressed: testing ? null : onTest,
                icon: testing
                    ? SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colorScheme.primary,
                        ),
                      )
                    : Icon(
                        Icons.speed_outlined,
                        color: colorScheme.onSurface.withOpacity(0.55),
                      ),
              ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}

class _HandlerMetricsTrailing extends StatelessWidget {
  const _HandlerMetricsTrailing({
    required this.metrics,
    this.sortMode = _LocationSortMode.none,
  });

  final AggregatedHandlerMetrics metrics;
  final _LocationSortMode sortMode;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final speedText = formatSpeedBytesPerSec(metrics.speed);
    final pingText = formatPingMs(metrics.ping);
    final IconData usableIcon;
    final Color usableColor;
    switch (metrics.usable) {
      case UsableStatus.ok:
        usableIcon = Icons.check_circle_outline;
        usableColor = Colors.green;
      case UsableStatus.down:
        usableIcon = Icons.cancel_outlined;
        usableColor = colorScheme.error;
      case UsableStatus.unknown:
        usableIcon = Icons.remove_circle_outline;
        usableColor = colorScheme.onSurface.withOpacity(0.35);
    }

    final normalStyle = TextStyle(
      fontSize: 12,
      color: colorScheme.onSurface.withOpacity(0.70),
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final highlightStyle = TextStyle(
      fontSize: 12,
      color: colorScheme.primary,
      fontWeight: FontWeight.w700,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

    final metricsColumn = <Widget>[
      if (speedText.isNotEmpty)
        Text(
          speedText,
          style: sortMode == _LocationSortMode.speed
              ? highlightStyle
              : normalStyle,
        ),
      if (pingText.isNotEmpty)
        Text(
          pingText,
          style: sortMode == _LocationSortMode.ping
              ? highlightStyle
              : normalStyle,
        ),
    ];

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (metrics.usable != UsableStatus.unknown) ...[
          Icon(usableIcon, size: 18, color: usableColor),
          if (metricsColumn.isNotEmpty) const SizedBox(width: 8),
        ],
        if (metricsColumn.isNotEmpty)
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: metricsColumn,
          ),
      ],
    );
  }
}

class _LocationSortButton extends StatelessWidget {
  const _LocationSortButton({
    required this.label,
    required this.active,
    required this.onPressed,
  });

  final String label;
  final bool active;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final color = active
        ? colorScheme.primary
        : colorScheme.onSurface.withOpacity(0.55);
    return Tooltip(
      message: '${l10n.sort}: $label',
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.sort, size: 20, color: color),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  height: 1.1,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Countries {
  List<String> popular;
  List<String> others;

  Countries({required this.popular, required this.others});

  factory Countries.fromJson(Map<String, dynamic> json) {
    return Countries(
      popular: (json['popular'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      others: (json['others'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'popular': popular, 'others': others};
  }
}
