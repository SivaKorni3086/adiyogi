import 'package:flutter/foundation.dart';

/// Centralised environment configuration.
///
/// Controls feature flags, testing toggles, and build-mode checks
/// so the rest of the codebase never has to query `kDebugMode` directly.
abstract class EnvironmentConfig {
  EnvironmentConfig._();

  /// Whether the app is running in testing / QA mode.
  ///
  /// Toggle this to `true` during internal testing builds.
  /// In CI you can override via `--dart-define=IS_TESTING=true`.
  static const bool isTesting = bool.fromEnvironment(
    'IS_TESTING',
    defaultValue: kDebugMode,
  );

  /// Whether the app is running in debug mode.
  static const bool isDebug = kDebugMode;

  /// Whether the app is running in release / production mode.
  static const bool isRelease = kReleaseMode;

  /// Whether the app is running in profile mode.
  static const bool isProfile = kProfileMode;
}
