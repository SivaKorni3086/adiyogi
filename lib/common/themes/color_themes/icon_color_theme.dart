import 'dart:ui';

/// Semantic icon colours.
///
/// Access via `context.appColors.iconColorTheme.<token>`.
class IconColorTheme {
  // ── Default ───────────────────────────────────────────────────────
  final Color defaultPrimary = const Color(0xFFFFFFFF);
  final Color defaultSecondary = const Color(0xFFE3E3E3);
  final Color defaultTertiary = const Color(0xFFADADAD);

  // ── On-neutral ────────────────────────────────────────────────────
  final Color onNeutral = const Color(0xFF0F0F0F);
  final Color onNeutralSecondary = const Color(0xFF1E1E1E);
  final Color onNeutralTertiary = const Color(0xFF2E2E2E);

  // ── Brand ─────────────────────────────────────────────────────────
  final Color brandPrimary = const Color(0xFF6C63FF);
  final Color brandSecondary = const Color(0xFF8B78FF);
  final Color brandTertiary = const Color(0xFFB0A1FF);
  final Color brandOnBrand = const Color(0xFFD4CBFF);

  // ── Positive ──────────────────────────────────────────────────────
  final Color positiveDefault = const Color(0xFF5BD1B9);
  final Color positiveSecondary = const Color(0xFF32C6A7);
  final Color positiveTertiary = const Color(0xFF079B7D);
  final Color positiveOnPositive = const Color(0xFFADE8DC);

  // ── Warning ───────────────────────────────────────────────────────
  final Color warningDefault = const Color(0xFFE8B931);
  final Color warningSecondary = const Color(0xFFE5A000);
  final Color warningTertiary = const Color(0xFFBF6A02);

  // ── Danger ────────────────────────────────────────────────────────
  final Color dangerDefault = const Color(0xFFEF446E);
  final Color dangerSecondary = const Color(0xFFEC1F52);
  final Color dangerTertiary = const Color(0xFFC41944);
  final Color dangerOnDanger = const Color(0xFFF8B4C5);

  // ── Disabled ──────────────────────────────────────────────────────
  final Color disabledPrimary = const Color(0xFF5C5C5C);
  final Color disabledSecondary = const Color(0xFF777777);
  final Color disabledDefault = const Color(0xFFFFFFFF);

  // ── Navigation bar ────────────────────────────────────────────────
  final Color navSelected = const Color(0xFFFF920C);
  final Color navUnselected = const Color(0x99FFFFFF); // white 60%
}
