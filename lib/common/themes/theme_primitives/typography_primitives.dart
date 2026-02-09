import 'package:flutter/material.dart';

/// Raw typography tokens — font families, scale sizes, and weight constants.
///
/// Used by [AppTextTheme] to build the full text style set.
abstract class TypographyPrimitives {
  TypographyPrimitives._();

  // ── Font families ─────────────────────────────────────────────────
  static const String familyGeist = 'Geist';
  static const String familyTrirong = 'Trirong';

  // ── Scale ─────────────────────────────────────────────────────────
  static const double scale10 = 10.0;
  static const double scale12 = 12.0;
  static const double scale14 = 14.0;
  static const double scale16 = 16.0;
  static const double scale18 = 18.0;
  static const double scale20 = 20.0;
  static const double scale22 = 22.0;
  static const double scale24 = 24.0;
  static const double scale28 = 28.0;
  static const double scale32 = 32.0;
  static const double scale40 = 40.0;
  static const double scale48 = 48.0;
  static const double scale64 = 64.0;
  static const double scale72 = 72.0;

  // ── Weights ───────────────────────────────────────────────────────
  static const FontWeight weightThin = FontWeight.w100;
  static const FontWeight weightExtraLight = FontWeight.w200;
  static const FontWeight weightLight = FontWeight.w300;
  static const FontWeight weightRegular = FontWeight.w400;
  static const FontWeight weightMedium = FontWeight.w500;
  static const FontWeight weightSemiBold = FontWeight.w600;
  static const FontWeight weightBold = FontWeight.w700;
  static const FontWeight weightExtraBold = FontWeight.w800;
  static const FontWeight weightBlack = FontWeight.w900;
}
