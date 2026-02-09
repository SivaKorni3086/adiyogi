import 'package:flutter/material.dart';

import 'package:adiyogi/common/themes/theme_primitives/color_primitives.dart';
import 'package:adiyogi/common/themes/theme_primitives/typography_primitives.dart';

/// App-level text-style theme that plugs into [ThemeData.extensions].
///
/// Access via:
/// ```dart
/// final textTheme = Theme.of(context).extension<AppTextTheme>()!;
/// ```
class AppTextTheme extends ThemeExtension<AppTextTheme> {
  final TextStyle titleHero;
  final TextStyle titlePage;
  final TextStyle titlePageSmall;
  final TextStyle titleQuote;

  final TextStyle heading;
  final TextStyle subheading;
  final TextStyle subheadingSmall;

  final TextStyle bodyBase;
  final TextStyle bodyMedium;
  final TextStyle bodyStrong;
  final TextStyle bodyLink;
  final TextStyle bodySmall;
  final TextStyle bodySmallStrong;

  final TextStyle captionBig;
  final TextStyle captionSmall;

  final TextStyle quoteSmall;

  final TextStyle labelBig;
  final TextStyle labelBase;
  final TextStyle labelSmall;
  final TextStyle labelXS;

  final TextStyle numericXL;
  final TextStyle numericLarge;
  final TextStyle numericMedium;
  final TextStyle numericSmall;
  final TextStyle numericXS;

  AppTextTheme({
    required this.titleHero,
    required this.titlePage,
    required this.titlePageSmall,
    required this.titleQuote,
    required this.heading,
    required this.subheading,
    required this.subheadingSmall,
    required this.bodyBase,
    required this.bodyMedium,
    required this.bodyStrong,
    required this.bodyLink,
    required this.bodySmall,
    required this.bodySmallStrong,
    required this.captionBig,
    required this.captionSmall,
    required this.quoteSmall,
    required this.labelBig,
    required this.labelBase,
    required this.labelSmall,
    required this.labelXS,
    required this.numericXL,
    required this.numericLarge,
    required this.numericMedium,
    required this.numericSmall,
    required this.numericXS,
  });

  @override
  ThemeExtension<AppTextTheme> copyWith({
    TextStyle? titleHero,
    TextStyle? titlePage,
    TextStyle? titlePageSmall,
    TextStyle? titleQuote,
    TextStyle? heading,
    TextStyle? subheading,
    TextStyle? subheadingSmall,
    TextStyle? bodyBase,
    TextStyle? bodyMedium,
    TextStyle? bodyStrong,
    TextStyle? bodyLink,
    TextStyle? bodySmall,
    TextStyle? bodySmallStrong,
    TextStyle? captionBig,
    TextStyle? captionSmall,
    TextStyle? quoteSmall,
    TextStyle? labelBig,
    TextStyle? labelBase,
    TextStyle? labelSmall,
    TextStyle? labelXS,
    TextStyle? numericXL,
    TextStyle? numericLarge,
    TextStyle? numericMedium,
    TextStyle? numericSmall,
    TextStyle? numericXS,
  }) {
    return AppTextTheme(
      titleHero: titleHero ?? this.titleHero,
      titlePage: titlePage ?? this.titlePage,
      titlePageSmall: titlePageSmall ?? this.titlePageSmall,
      titleQuote: titleQuote ?? this.titleQuote,
      heading: heading ?? this.heading,
      subheading: subheading ?? this.subheading,
      subheadingSmall: subheadingSmall ?? this.subheadingSmall,
      bodyBase: bodyBase ?? this.bodyBase,
      bodyMedium: bodyMedium ?? this.bodyMedium,
      bodyStrong: bodyStrong ?? this.bodyStrong,
      bodyLink: bodyLink ?? this.bodyLink,
      bodySmall: bodySmall ?? this.bodySmall,
      bodySmallStrong: bodySmallStrong ?? this.bodySmallStrong,
      captionBig: captionBig ?? this.captionBig,
      captionSmall: captionSmall ?? this.captionSmall,
      quoteSmall: quoteSmall ?? this.quoteSmall,
      labelBig: labelBig ?? this.labelBig,
      labelBase: labelBase ?? this.labelBase,
      labelSmall: labelSmall ?? this.labelSmall,
      labelXS: labelXS ?? this.labelXS,
      numericXL: numericXL ?? this.numericXL,
      numericLarge: numericLarge ?? this.numericLarge,
      numericMedium: numericMedium ?? this.numericMedium,
      numericSmall: numericSmall ?? this.numericSmall,
      numericXS: numericXS ?? this.numericXS,
    );
  }

  @override
  ThemeExtension<AppTextTheme> lerp(
    ThemeExtension<AppTextTheme>? other,
    double t,
  ) {
    if (other is! AppTextTheme) return this;
    return AppTextTheme(
      titleHero: TextStyle.lerp(titleHero, other.titleHero, t)!,
      titlePage: TextStyle.lerp(titlePage, other.titlePage, t)!,
      titlePageSmall: TextStyle.lerp(titlePageSmall, other.titlePageSmall, t)!,
      titleQuote: TextStyle.lerp(titleQuote, other.titleQuote, t)!,
      heading: TextStyle.lerp(heading, other.heading, t)!,
      subheading: TextStyle.lerp(subheading, other.subheading, t)!,
      subheadingSmall: TextStyle.lerp(subheadingSmall, other.subheadingSmall, t)!,
      bodyBase: TextStyle.lerp(bodyBase, other.bodyBase, t)!,
      bodyMedium: TextStyle.lerp(bodyMedium, other.bodyMedium, t)!,
      bodyStrong: TextStyle.lerp(bodyStrong, other.bodyStrong, t)!,
      bodyLink: TextStyle.lerp(bodyLink, other.bodyLink, t)!,
      bodySmall: TextStyle.lerp(bodySmall, other.bodySmall, t)!,
      bodySmallStrong: TextStyle.lerp(bodySmallStrong, other.bodySmallStrong, t)!,
      captionBig: TextStyle.lerp(captionBig, other.captionBig, t)!,
      captionSmall: TextStyle.lerp(captionSmall, other.captionSmall, t)!,
      quoteSmall: TextStyle.lerp(quoteSmall, other.quoteSmall, t)!,
      labelBig: TextStyle.lerp(labelBig, other.labelBig, t)!,
      labelBase: TextStyle.lerp(labelBase, other.labelBase, t)!,
      labelSmall: TextStyle.lerp(labelSmall, other.labelSmall, t)!,
      labelXS: TextStyle.lerp(labelXS, other.labelXS, t)!,
      numericXL: TextStyle.lerp(numericXL, other.numericXL, t)!,
      numericLarge: TextStyle.lerp(numericLarge, other.numericLarge, t)!,
      numericMedium: TextStyle.lerp(numericMedium, other.numericMedium, t)!,
      numericSmall: TextStyle.lerp(numericSmall, other.numericSmall, t)!,
      numericXS: TextStyle.lerp(numericXS, other.numericXS, t)!,
    );
  }

  /// Default typography — uses Geist for UI, Trirong for decorative titles.
  static AppTextTheme defaultTypography() {
    return AppTextTheme(
      // ── Titles ──────────────────────────────────────────────────────
      titleHero: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale48,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutral200,
        letterSpacing: -0.04,
        height: 1.0,
      ),
      titlePage: const TextStyle(
        fontFamily: TypographyPrimitives.familyTrirong,
        fontSize: TypographyPrimitives.scale40,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutralWhite,
        height: 1.05,
        letterSpacing: -0.04,
      ),
      titlePageSmall: const TextStyle(
        fontFamily: TypographyPrimitives.familyTrirong,
        fontSize: TypographyPrimitives.scale32,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutralWhite,
        height: 1.05,
        letterSpacing: -0.03,
      ),
      titleQuote: const TextStyle(
        fontFamily: TypographyPrimitives.familyTrirong,
        fontSize: TypographyPrimitives.scale22,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutralWhite,
        height: 1.15,
        letterSpacing: -0.02,
      ),

      // ── Headings ────────────────────────────────────────────────────
      heading: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale20,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutral200,
        height: 1.25,
        letterSpacing: -0.02,
      ),
      subheading: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale18,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutral200,
        letterSpacing: -0.03,
      ),
      subheadingSmall: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale16,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutral200,
        letterSpacing: -0.02,
      ),

      // ── Body ────────────────────────────────────────────────────────
      bodyBase: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale16,
        fontWeight: TypographyPrimitives.weightRegular,
        color: ColorPrimitives.neutral200,
        height: 1.25,
        letterSpacing: -0.02,
      ),
      bodyMedium: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale16,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutral200,
        height: 1.25,
        letterSpacing: -0.02,
      ),
      bodyStrong: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale16,
        fontWeight: TypographyPrimitives.weightBold,
        color: ColorPrimitives.neutral200,
        height: 1.25,
        letterSpacing: -0.02,
      ),
      bodyLink: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale16,
        fontWeight: TypographyPrimitives.weightRegular,
        color: ColorPrimitives.neutral200,
        decoration: TextDecoration.underline,
        height: 1.25,
        letterSpacing: -0.02,
      ),
      bodySmall: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale14,
        fontWeight: TypographyPrimitives.weightRegular,
        color: ColorPrimitives.neutral200,
        height: 1.25,
        letterSpacing: -0.02,
      ),
      bodySmallStrong: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale14,
        fontWeight: TypographyPrimitives.weightBold,
        color: ColorPrimitives.neutral200,
        letterSpacing: -0.01,
        height: 1.25,
      ),

      // ── Captions ────────────────────────────────────────────────────
      captionBig: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale12,
        fontWeight: TypographyPrimitives.weightRegular,
        color: ColorPrimitives.neutral200,
        letterSpacing: 0,
        height: 1.2,
      ),
      captionSmall: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale10,
        fontWeight: TypographyPrimitives.weightMedium,
        height: 1.2,
        color: ColorPrimitives.neutral200,
        letterSpacing: 0,
      ),
      quoteSmall: const TextStyle(
        fontFamily: TypographyPrimitives.familyTrirong,
        fontSize: TypographyPrimitives.scale10,
        fontWeight: TypographyPrimitives.weightMedium,
        height: 1.15,
        color: ColorPrimitives.neutralWhite,
      ),

      // ── Labels ──────────────────────────────────────────────────────
      labelBig: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale18,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutral200,
        height: 1.0,
        letterSpacing: -0.03,
      ),
      labelBase: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale16,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutral200,
        height: 1.0,
        letterSpacing: -0.03,
      ),
      labelSmall: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale14,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutral200,
        height: 1.0,
        letterSpacing: -0.02,
      ),
      labelXS: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale12,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutral200,
        height: 1.0,
        letterSpacing: 0,
      ),

      // ── Numerics ────────────────────────────────────────────────────
      numericXL: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale64,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutral200,
        height: 1.2,
        letterSpacing: -0.04,
      ),
      numericLarge: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale48,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutral200,
        height: 1.1,
        letterSpacing: -0.04,
      ),
      numericMedium: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale40,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutral200,
        letterSpacing: -0.04,
        height: 1.1,
      ),
      numericSmall: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale32,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutral200,
        height: 1.1,
        letterSpacing: -0.04,
      ),
      numericXS: const TextStyle(
        fontFamily: TypographyPrimitives.familyGeist,
        fontSize: TypographyPrimitives.scale24,
        fontWeight: TypographyPrimitives.weightMedium,
        color: ColorPrimitives.neutral200,
        height: kTextHeightNone,
        letterSpacing: -0.04,
      ),
    );
  }
}
