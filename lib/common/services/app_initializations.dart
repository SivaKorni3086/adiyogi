import 'dart:async';

import 'package:adiyogi/common/services/logger.dart';

/// Handles all async initializations that must complete
/// before (or just after) the first frame.
///
/// Mirrors the `AppInitializer` pattern from miracle-app.
class AppInitializer {
  AppInitializer._();
  static final AppInitializer instance = AppInitializer._();

  final Completer<void> _ready = Completer<void>();

  /// Awaits until all critical services are ready.
  Future<void> waitForInitialization() => _ready.future;

  /// Kicks off all initializations.
  ///
  /// Called once from `main()` after `runApp()`.
  Future<void> initialize() async {
    try {
      // ── Add async init calls here as the app grows ──────────────
      // e.g. await RemoteConfigService.init();
      // e.g. await AnalyticsService.init();
      // e.g. await NotificationService.init();

      logger.info('App initialization complete');
    } catch (e, st) {
      logger.error('App initialization failed', e, st);
    } finally {
      if (!_ready.isCompleted) _ready.complete();
    }
  }
}
