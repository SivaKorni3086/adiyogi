import 'package:flutter/foundation.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// Central logging service for the entire app.
///
/// Usage:
/// ```dart
/// logger.info('General message');
/// navigationLog.info('Navigated to /home');
/// apiLog.error('Request failed', error, stackTrace);
/// ```
///
/// **Rule**: Never use `print()` or `debugPrint()`. Always use these loggers.

late final Talker logger;
late final Talker navigationLog;
late final Talker apiLog;
late final Talker audioLog;
late final Talker videoLog;
late final Talker analyticsLog;

/// Initialise all logger instances.
///
/// Must be called **before** `runApp()` in `main()`.
void initLoggers() {
  logger = TalkerFlutter.init(
    settings: TalkerSettings(
      useHistory: true,
      useConsoleLogs: kDebugMode,
    ),
  );

  navigationLog = TalkerFlutter.init(
    settings: TalkerSettings(
      useHistory: true,
      useConsoleLogs: kDebugMode,
    ),
  );

  apiLog = TalkerFlutter.init(
    settings: TalkerSettings(
      useHistory: true,
      useConsoleLogs: kDebugMode,
    ),
  );

  audioLog = TalkerFlutter.init(
    settings: TalkerSettings(
      useHistory: true,
      useConsoleLogs: kDebugMode,
    ),
  );

  videoLog = TalkerFlutter.init(
    settings: TalkerSettings(
      useHistory: true,
      useConsoleLogs: kDebugMode,
    ),
  );

  analyticsLog = TalkerFlutter.init(
    settings: TalkerSettings(
      useHistory: true,
      useConsoleLogs: kDebugMode,
    ),
  );
}
