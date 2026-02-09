import 'package:adiyogi/common/services/logger.dart';

/// Handles graceful cleanup of services when the app is being torn down.
///
/// Mirrors the `AppDisposer` pattern from miracle-app.
abstract class AppDisposer {
  AppDisposer._();

  /// Disposes all long-lived services.
  ///
  /// Called from the root widget's `useEffect` cleanup callback.
  static void dispose() {
    // ── Add service disposal calls here ───────────────────────────
    // e.g. AudioPlayerService.instance.dispose();
    // e.g. AnalyticsService.instance.dispose();

    logger.info('App services disposed');
  }
}
