import 'dart:ui';

/// Semantic text colours.
///
/// Access via `context.appColors.textColorTheme.<token>`.
class TextColorTheme {
  // ── Default ───────────────────────────────────────────────────────
  final Color defaultPrimary = const Color(0xFFFFFFFF);
  final Color defaultSecondary = const Color(0xFFFFFFFF).withValues(alpha: 0.6);
  final Color defaultTertiary = const Color(0xFFFFFFFF).withValues(alpha: 0.4);

  // ── Alpha variants ────────────────────────────────────────────────
  final Color alphaTrans80 = const Color(0xFFFFFFFF).withValues(alpha: 0.8);
  final Color alphaTrans60 = const Color(0xFFFFFFFF).withValues(alpha: 0.6);
  final Color alphaTrans40 = const Color(0xFFFFFFFF).withValues(alpha: 0.4);
  final Color alphaTrans20 = const Color(0xFFFFFFFF).withValues(alpha: 0.2);
  final Color alphaTrans10 = const Color(0xFFFFFFFF).withValues(alpha: 0.1);

  // ── On-neutral (for light / neutral backgrounds) ──────────────────
  final Color onNeutral = const Color(0xFF0F0F0F);
  final Color onNeutralSecondary = const Color(0xFF1E1E1E);
  final Color onNeutralTertiary = const Color(0xFF2E2E2E);

  // ── Brand ─────────────────────────────────────────────────────────
  final Color brandPrimary = const Color(0xFF6C63FF);
  final Color brandSecondary = const Color(0xFF8B78FF);
  final Color brandTertiary = const Color(0xFFB0A1FF);
  final Color brandOnBrand = const Color(0xFFD4CBFF);

  // ── Positive ──────────────────────────────────────────────────────
  final Color positiveDefault = const Color(0xFF32C6A7);
  final Color positiveSecondary = const Color(0xFF09BB96);
  final Color positiveTertiary = const Color(0xFF079B7D);
  final Color positiveOnPositive = const Color(0xFFADE8DC);

  // ── Warning ───────────────────────────────────────────────────────
  final Color warningDefault = const Color(0xFFE8B931);
  final Color warningSecondary = const Color(0xFFE5A000);
  final Color warningTertiary = const Color(0xFFBF6A02);
  final Color warningOnWarning = const Color(0xFF401B01);

  // ── Danger ────────────────────────────────────────────────────────
  final Color dangerDefault = const Color(0xFFEF446E);
  final Color dangerSecondary = const Color(0xFFEC1F52);
  final Color dangerTertiary = const Color(0xFFC41944);
  final Color dangerOnDanger = const Color(0xFFF8B4C5);

  // ── Disabled ──────────────────────────────────────────────────────
  final Color disabledPrimary = const Color(0xFF5C5C5C);
  final Color disabledSecondary = const Color(0xFF4C4C4C);
}
