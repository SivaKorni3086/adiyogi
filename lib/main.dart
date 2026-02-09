import 'dart:async';

import 'package:device_preview_plus/device_preview_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mmkv/mmkv.dart';
import 'package:talker_flutter/talker_flutter.dart';

import 'package:adiyogi/common/config/environment_config.dart';
import 'package:adiyogi/common/router/app_router.dart';
import 'package:adiyogi/common/services/app_dispositions.dart';
import 'package:adiyogi/common/services/app_initializations.dart';
import 'package:adiyogi/common/services/logger.dart' as app_logger;
import 'package:adiyogi/common/themes/app_theme.dart';
import 'package:adiyogi/translations_generated/translations.g.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialise loggers before anything else so every service can log.
  app_logger.initLoggers();

  await Future.wait([
    MMKV.initialize(),
    // Add other async inits here as the app grows:
    // Firebase.initializeApp(),
  ]);

  // Lock orientation to portrait — all screens are portrait-only.
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // System chrome styling — adapts to theme mode at runtime.
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.light,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(
    ProviderScope(
      child: DevicePreview(
        enabled: EnvironmentConfig.isRelease,
        builder: (ctx) => TranslationProvider(child: const AdiyogiApp()),
      ),
    ),
  );
}

class AdiyogiApp extends HookConsumerWidget {
  const AdiyogiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      void init() async {
        await AppInitializer.instance.initialize();
      }

      init();
      return () {
        AppDisposer.dispose();
      };
    }, []);

    return MaterialApp.router(
      title: 'Adiyogi',
      debugShowCheckedModeBanner: EnvironmentConfig.isTesting,

      // ── DevicePreview integration ──────────────────────────────────
      builder: DevicePreview.appBuilder,

      // ── Theme (follows system light/dark) ──────────────────────────
      themeMode: ThemeMode.system,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,

      // ── Localization ───────────────────────────────────────────────
      locale: TranslationProvider.of(context).flutterLocale,
      supportedLocales: AppLocaleUtils.supportedLocales,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,

      // ── Router ─────────────────────────────────────────────────────
      routerConfig: appRouter,
    );
  }
}
