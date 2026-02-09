import 'package:flutter/material.dart';

/// Raw colour constants — the single source-of-truth for every colour
/// value used across the app.
///
/// Organised by semantic groups (neutral, brand, success, warning, danger, misc).
/// Higher-level theme classes (`TextColorTheme`, `BgColorTheme`, etc.)
/// reference these primitives.
abstract class ColorPrimitives {
  ColorPrimitives._();

  // ── Neutral ───────────────────────────────────────────────────────
  static const Color neutral100 = Color(0xFFE3E3E3);
  static const Color neutral200 = Color(0xFFADADAD);
  static const Color neutral400 = Color(0xFF777777);
  static const Color neutral500 = Color(0xFF5C5C5C);
  static const Color neutral600 = Color(0xFF4C4C4C);
  static const Color neutral700 = Color(0xFF3D3D3D);
  static const Color neutral800 = Color(0xFF2E2E2E);
  static const Color neutral900 = Color(0xFF1E1E1E);
  static const Color neutralBlack = Color(0xFF0F0F0F);
  static const Color neutralWhite = Color(0xFFFFFFFF);

  // ── Brand ─────────────────────────────────────────────────────────
  static const Color brand100 = Color(0xFFD4CBFF);
  static const Color brand200 = Color(0xFFB0A1FF);
  static const Color brand300 = Color(0xFF8B78FF);
  static const Color brand400 = Color(0xFF6C63FF);
  static const Color brand500 = Color(0xFF5549E0);
  static const Color brand600 = Color(0xFF4138B8);
  static const Color brand700 = Color(0xFF302A8F);
  static const Color brand800 = Color(0xFF211D66);
  static const Color brand900 = Color(0xFF13103D);
  static const Color brand1000 = Color(0xFF0A0820);

  // ── Success ───────────────────────────────────────────────────────
  static const Color success100 = Color(0xFFADE8DC);
  static const Color success200 = Color(0xFF84DDCA);
  static const Color success300 = Color(0xFF5BD1B9);
  static const Color success400 = Color(0xFF32C6A7);
  static const Color success500 = Color(0xFF09BB96);
  static const Color success600 = Color(0xFF079B7D);
  static const Color success700 = Color(0xFF067C64);
  static const Color success800 = Color(0xFF045D4B);
  static const Color success900 = Color(0xFF033E32);
  static const Color success1000 = Color(0xFF011F19);

  // ── Warning ───────────────────────────────────────────────────────
  static const Color warning100 = Color(0xFFFFFBEB);
  static const Color warning200 = Color(0xFFFFF1C2);
  static const Color warning300 = Color(0xFFFFE8A3);
  static const Color warning400 = Color(0xFFE8B931);
  static const Color warning500 = Color(0xFFE5A000);
  static const Color warning600 = Color(0xFFBF6A02);
  static const Color warning700 = Color(0xFF975102);
  static const Color warning800 = Color(0xFF682D03);
  static const Color warning900 = Color(0xFF522504);
  static const Color warning1000 = Color(0xFF401B01);

  // ── Danger ────────────────────────────────────────────────────────
  static const Color danger100 = Color(0xFFF8B4C5);
  static const Color danger200 = Color(0xFFF58FA8);
  static const Color danger300 = Color(0xFFF2698B);
  static const Color danger400 = Color(0xFFEF446E);
  static const Color danger500 = Color(0xFFEC1F52);
  static const Color danger600 = Color(0xFFC41944);
  static const Color danger700 = Color(0xFF9D1436);
  static const Color danger800 = Color(0xFF760F29);
  static const Color danger900 = Color(0xFF4E0A1B);
  static const Color danger1000 = Color(0xFF27050D);

  // ── Accent ─────────────────────────────────────────────────────────
  static const Color accentOrange = Color(0xFFFF920C);

  // ── Navigation ────────────────────────────────────────────────────
  static const Color navBase = Color(0xFF04062C);

  // ── Misc ──────────────────────────────────────────────────────────
  static const Color miscDataGreen = Color(0xFF98B467);
  static const Color miscSilkBlue = Color(0xFF3D95B4);
  static const Color miscPastelOrange = Color(0xFFEE9958);
  static const Color miscTurtleGreen = Color(0xFF2E9885);
}
