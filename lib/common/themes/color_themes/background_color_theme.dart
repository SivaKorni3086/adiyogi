import 'dart:ui';

/// Semantic background / surface colours.
///
/// Access via `context.appColors.bgColorTheme.<token>`.
class BgColorTheme {
  // ── Surface ───────────────────────────────────────────────────────
  final Color surfaceBase = const Color(0xFF000000);
  final Color surfaceL1 = const Color(0xFF1E1E1E);
  final Color surfaceL2 = const Color(0xFF25272F);
  
  final Color secondaryBluePrimary = const Color(0xFF212DD2);

  // ── Primary / Secondary / Tertiary ────────────────────────────────
  final Color primary = const Color(0xFF1E1E1E);
  final Color primaryPressed = const Color(0xFF3D3D3D);
  final Color secondary = const Color(0xFF2E2E2E);
  final Color secondaryPressed = const Color(0xFF1E1E1E);
  final Color tertiary = const Color(0xFF3D3D3D);
  final Color tertiaryPressed = const Color(0xFF2E2E2E);

  final Color defaultSecondary = const Color(0xff393B43);

  // ── Neutral ───────────────────────────────────────────────────────
  final Color neutralPrimary = const Color(0xFFFFFFFF);
  final Color neutralPrimaryPressed = const Color(0xFFADADAD);
  final Color neutralSecondary = const Color(0xFFE3E3E3);
  final Color neutralSecondaryPressed = const Color(0xFFFFFFFF);
  final Color neutralTertiary = const Color(0xFFADADAD);
  final Color neutralTertiaryPressed = const Color(0xFFADADAD);
  final Color neutralTransparent1 = const Color(0xFFFFFFFF).withValues(alpha: 0.1);
  final Color neutralTransparent2 = const Color.fromRGBO(255, 255, 255, 0.25);

  // ── Brand ─────────────────────────────────────────────────────────
  final Color brandPrimary = const Color(0xFF6C63FF);
  final Color brandPrimaryPressed = const Color(0xFF5549E0);
  final Color brandSecondary = const Color(0xFF5549E0);
  final Color brandSecondaryPressed = const Color(0xFF4138B8);
  final Color brandTertiary = const Color(0xFF4138B8);
  final Color brandTertiaryPressed = const Color(0xFF302A8F);
  final Color brandIshaOrange = const Color(0xFFCE4520);

  // ── Positive ──────────────────────────────────────────────────────
  final Color positiveDefault = const Color(0xFF067C64);
  final Color positivePressed = const Color(0xFF045D4B);
  final Color positiveSecondary = const Color(0xFF045D4B);
  final Color positiveSecondaryPressed = const Color(0xFF033E32);

  // ── Warning ───────────────────────────────────────────────────────
  final Color warningDefault = const Color(0xFFE8B931);
  final Color warningPressed = const Color(0xFFE5A000);
  final Color warningSecondary = const Color(0xFF682D03);
  final Color warningSecondaryPressed = const Color(0xFF522504);

  // ── Danger ────────────────────────────────────────────────────────
  final Color dangerDefault = const Color(0xFFC41944);
  final Color dangerPressed = const Color(0xFF9D1436);
  final Color dangerSecondary = const Color(0xFF760F29);
  final Color dangerSecondaryPressed = const Color(0xFF4E0A1B);

  // ── Misc ──────────────────────────────────────────────────────────
  final Color selectedBase = const Color(0xFFFFFFFF);
  final Color disabledDefault = const Color(0xFF3D3D3D);
  final Color overlayDefault = const Color(0xFF12141C);
  final Color fixedNeutralBoldest = const Color(0xFF0F0F0F);

  // ── Navigation bar gradient ───────────────────────────────────────
  final Color navGradientStart = const Color(0x0004062C); // rgba(4,6,44, 0)
  final Color navGradientMid = const Color(0x9904062C); // rgba(4,6,44, 0.6)
  final Color navGradientEnd = const Color(0xFF04062C); // #04062C solid
}
