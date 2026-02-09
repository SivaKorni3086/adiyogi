import 'dart:ui';

/// Semantic border colours.
///
/// Access via `context.appColors.borderColorTheme.<token>`.
class BorderColorTheme {
  // ── Default ───────────────────────────────────────────────────────
  final Color defaultBorder = const Color(0xFF4C4C4C);
  final Color defaultSubtle = const Color.fromARGB(15, 255, 255, 255);
  final Color defaultSecondary = const Color(0xFF777777);
  final Color defaultNeutral = const Color(0xFFE3E3E3);
  final Color neutralMedium = const Color(0x33FFFFFF);
  final Color defaultTransparent = const Color(0xFF0F0F0F);

  // ── Brand ─────────────────────────────────────────────────────────
  final Color brandPrimary = const Color(0xFF6C63FF);
  final Color brandSecondary = const Color(0xFF8B78FF);
  final Color brandTertiary = const Color(0xFFB0A1FF);

  // ── Positive ──────────────────────────────────────────────────────
  final Color positiveDefault = const Color(0xFF5BD1B9);
  final Color positiveSecondary = const Color(0xFF32C6A7);
  final Color positiveTertiary = const Color(0xFF079B7D);

  // ── Warning ───────────────────────────────────────────────────────
  final Color warningDefault = const Color(0xFFFFE8A3);
  final Color warningSecondary = const Color(0xFFE8B931);
  final Color warningTertiary = const Color(0xFFBF6A02);

  // ── Danger ────────────────────────────────────────────────────────
  final Color dangerDefault = const Color(0xFFF2698B);
  final Color dangerSecondary = const Color(0xFFEF446E);
  final Color dangerTertiary = const Color(0xFFEC1F52);

  // ── Disabled ──────────────────────────────────────────────────────
  final Color disabledDefault = const Color(0xFF4C4C4C);
}
