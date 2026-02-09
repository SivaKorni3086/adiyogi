import 'package:flutter/material.dart';

import 'package:adiyogi/common/themes/color_themes/app_colors.dart';
import 'package:adiyogi/common/themes/text_themes/app_text_theme.dart';
import 'package:adiyogi/common/themes/theme_primitives/color_primitives.dart';

/// Builds the app's [ThemeData] with custom [ThemeExtension]s.
///
/// Usage in `MaterialApp`:
/// ```dart
/// theme: AppTheme.light,
/// darkTheme: AppTheme.dark,
/// themeMode: ThemeMode.system,
/// ```
///
/// Access extensions in widgets:
/// ```dart
/// final colors = Theme.of(context).extension<AppColorTheme>()!;
/// final typography = Theme.of(context).extension<AppTextTheme>()!;
/// ```
abstract class AppTheme {
  AppTheme._();

  // ── Dark theme ──────────────────────────────────────────────────────
  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        fontFamily: 'Geist',
        colorScheme: const ColorScheme.dark(
          primary: ColorPrimitives.brand400,
          secondary: ColorPrimitives.brand300,
          surface: ColorPrimitives.neutralBlack,
          surfaceDim: ColorPrimitives.neutralBlack,
        ),
        scaffoldBackgroundColor: ColorPrimitives.neutralBlack,
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: ColorPrimitives.neutralWhite,
          selectionColor: Colors.blue.withValues(alpha: 0.5),
          selectionHandleColor: Colors.blueAccent,
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: ColorPrimitives.neutralWhite,
        ),
      ).copyWith(
        extensions: [
          AppTextTheme.defaultTypography(),
          AppColorTheme.defaultColors(),
        ],
      );

  // ── Light theme ─────────────────────────────────────────────────────
  // Note: light theme currently mirrors dark with lightened surfaces.
  // Update colour values here once a dedicated light design system is ready.
  static ThemeData get light => ThemeData(
        brightness: Brightness.light,
        useMaterial3: true,
        fontFamily: 'Geist',
        colorScheme: const ColorScheme.light(
          primary: ColorPrimitives.brand400,
          secondary: ColorPrimitives.brand300,
          surface: ColorPrimitives.neutral100,
          surfaceDim: ColorPrimitives.neutral100,
        ),
        scaffoldBackgroundColor: ColorPrimitives.neutral100,
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: ColorPrimitives.neutralBlack,
          selectionColor: Colors.blue.withValues(alpha: 0.3),
          selectionHandleColor: Colors.blueAccent,
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: ColorPrimitives.brand400,
        ),
      ).copyWith(
        extensions: [
          AppTextTheme.defaultTypography(),
          AppColorTheme.defaultColors(),
        ],
      );
}
