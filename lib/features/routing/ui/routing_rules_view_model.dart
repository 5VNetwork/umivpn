import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:tm/android_app_lists.dart';
import 'package:tm/default.dart';
import 'package:tm/protos/vx/router/router.pb.dart';

import '../data/routing_rules_repository.dart';

/// The user rules of one routing mode. Every change is saved (and applied to
/// a running tunnel) right away.
class RoutingRulesViewModel extends ChangeNotifier {
  RoutingRulesViewModel(this._repository, {required DefaultRouteMode mode})
    : selectedMode = mode {
    _load(selectedMode);
  }

  final RoutingRulesRepository _repository;

  DefaultRouteMode selectedMode;
  List<RuleConfig> rules = [];

  /// Android only: in whitelist mode the apps that use the VPN, in the other
  /// modes the apps that skip it entirely.
  List<AndroidApp> apps = [];
  bool get hasApps => Platform.isAndroid;

  bool loading = false;
  String? error;

  /// Saves run one after another so quick edits are written in order.
  Future<void> _pendingSave = Future.value();
  bool _disposed = false;

  Future<void> changeMode(DefaultRouteMode mode) async {
    if (mode == selectedMode) {
      return;
    }
    selectedMode = mode;
    await _load(mode);
  }

  /// Rereads the rules, e.g. after rules were added from the log.
  Future<void> reload() => _load(selectedMode);

  Future<void> _load(DefaultRouteMode mode) async {
    loading = true;
    error = null;
    _notify();
    try {
      await _pendingSave;
      final loaded = await _repository.loadRules(mode);
      final loadedApps = hasApps
          ? await _repository.loadAndroidApps(mode)
          : <AndroidApp>[];
      // the user may have switched mode while loading
      if (mode == selectedMode) {
        rules = loaded;
        apps = loadedApps;
      }
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      _notify();
    }
  }

  /// New rules go first: they are usually the most specific.
  Future<void> add(RuleConfig rule) {
    rules = [rule, ...rules];
    return _save();
  }

  Future<void> replace(int index, RuleConfig rule) {
    rules = List.of(rules)..[index] = rule;
    return _save();
  }

  Future<void> remove(int index) {
    rules = List.of(rules)..removeAt(index);
    return _save();
  }

  /// [newIndex] is the final position, after removal at [oldIndex].
  Future<void> reorder(int oldIndex, int newIndex) {
    final next = List.of(rules);
    next.insert(newIndex, next.removeAt(oldIndex));
    rules = next;
    return _save();
  }

  /// Adds apps not in the Android app list yet. Saving reconnects the VPN
  /// when the mode is in use.
  Future<void> addApps(List<AndroidApp> added) {
    final next = mergeAndroidApps(apps, added);
    if (next.length == apps.length) {
      return Future.value();
    }
    return _saveApps(next);
  }

  Future<void> removeApp(int index) {
    return _saveApps(List.of(apps)..removeAt(index));
  }

  Future<void> _saveApps(List<AndroidApp> next) {
    apps = next;
    _notify();
    final mode = selectedMode;
    final done = _pendingSave.then((_) async {
      try {
        error = null;
        await _repository.saveAndroidApps(mode, next);
      } catch (e) {
        error = e.toString();
      }
      _notify();
    });
    _pendingSave = done;
    return done;
  }

  /// Failures are reported through [error].
  Future<void> _save() {
    _notify();
    final mode = selectedMode;
    final snapshot = rules.map((e) => e.deepCopy()).toList();
    final done = _pendingSave.then((_) async {
      try {
        error = null;
        await _repository.saveRules(mode, snapshot);
      } catch (e) {
        error = e.toString();
      }
      _notify();
    });
    _pendingSave = done;
    return done;
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
