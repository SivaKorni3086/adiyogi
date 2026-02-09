import 'package:flutter/material.dart';

import 'package:adiyogi/common/themes/color_themes/background_color_theme.dart';
import 'package:adiyogi/common/themes/color_themes/border_color_theme.dart';
import 'package:adiyogi/common/themes/color_themes/icon_color_theme.dart';
import 'package:adiyogi/common/themes/color_themes/text_color_theme.dart';
import 'package:adiyogi/common/themes/theme_primitives/color_primitives.dart';

/// App-level colour theme that plugs into [ThemeData.extensions].
///
/// Access via:
/// ```dart
/// final colors = Theme.of(context).extension<AppColorTheme>()!;
/// ```
///
/// Or through a convenience extension on `BuildContext` (see extensions/).
class AppColorTheme extends ThemeExtension<AppColorTheme> {
  final Color grey;
  final Color grey900;
  final Color grey300;
  final Color grey100;
  final Color shimmeringBackground;
  final Color scaffoldBackground;
  final Color appAccentColor;
  final Color white;
  final Color black;
  final Color transparentWhite75;
  final Color transparentWhite60;
  final Color transparentWhite50;
  final Color transparentWhite40;
  final Color transparentWhite25;
  final Color transparentWhite10;
  final Color modalBaseBg;

  final IconColorTheme iconColorTheme;
  final BorderColorTheme borderColorTheme;
  final TextColorTheme textColorTheme;
  final BgColorTheme bgColorTheme;

  AppColorTheme({
    required this.grey,
    required this.grey900,
    required this.grey300,
    required this.grey100,
    required this.shimmeringBackground,
    required this.scaffoldBackground,
    required this.appAccentColor,
    required this.white,
    required this.black,
    required this.transparentWhite75,
    required this.transparentWhite60,
    required this.transparentWhite50,
    required this.transparentWhite40,
    required this.transparentWhite25,
    required this.transparentWhite10,
    required this.modalBaseBg,
    required this.iconColorTheme,
    required this.borderColorTheme,
    required this.textColorTheme,
    required this.bgColorTheme,
  });

  @override
  ThemeExtension<AppColorTheme> copyWith({
    Color? grey,
    Color? grey900,
    Color? grey300,
    Color? grey100,
    Color? shimmeringBackground,
    Color? scaffoldBackground,
    Color? appAccentColor,
    Color? white,
    Color? black,
    Color? transparentWhite75,
    Color? transparentWhite60,
    Color? transparentWhite50,
    Color? transparentWhite40,
    Color? transparentWhite25,
    Color? transparentWhite10,
    Color? modalBaseBg,
    IconColorTheme? iconColorTheme,
    BorderColorTheme? borderColorTheme,
    TextColorTheme? textColorTheme,
    BgColorTheme? bgColorTheme,
  }) {
    return AppColorTheme(
      grey: grey ?? this.grey,
      grey900: grey900 ?? this.grey900,
      grey300: grey300 ?? this.grey300,
      grey100: grey100 ?? this.grey100,
      shimmeringBackground: shimmeringBackground ?? this.shimmeringBackground,
      scaffoldBackground: scaffoldBackground ?? this.scaffoldBackground,
      appAccentColor: appAccentColor ?? this.appAccentColor,
      white: white ?? this.white,
      black: black ?? this.black,
      transparentWhite75: transparentWhite75 ?? this.transparentWhite75,
      transparentWhite60: transparentWhite60 ?? this.transparentWhite60,
      transparentWhite50: transparentWhite50 ?? this.transparentWhite50,
      transparentWhite40: transparentWhite40 ?? this.transparentWhite40,
      transparentWhite25: transparentWhite25 ?? this.transparentWhite25,
      transparentWhite10: transparentWhite10 ?? this.transparentWhite10,
      modalBaseBg: modalBaseBg ?? this.modalBaseBg,
      iconColorTheme: iconColorTheme ?? this.iconColorTheme,
      borderColorTheme: borderColorTheme ?? this.borderColorTheme,
      textColorTheme: textColorTheme ?? this.textColorTheme,
      bgColorTheme: bgColorTheme ?? this.bgColorTheme,
    );
  }

  @override
  ThemeExtension<AppColorTheme> lerp(
    ThemeExtension<AppColorTheme>? other,
    double t,
  ) {
    if (other is! AppColorTheme) return this;
    return AppColorTheme(
      grey: Color.lerp(grey, other.grey, t)!,
      grey900: Color.lerp(grey900, other.grey900, t)!,
      grey300: Color.lerp(grey300, other.grey300, t)!,
      grey100: Color.lerp(grey100, other.grey100, t)!,
      shimmeringBackground: Color.lerp(shimmeringBackground, other.shimmeringBackground, t)!,
      scaffoldBackground: Color.lerp(scaffoldBackground, other.scaffoldBackground, t)!,
      appAccentColor: Color.lerp(appAccentColor, other.appAccentColor, t)!,
      white: Color.lerp(white, other.white, t)!,
      black: Color.lerp(black, other.black, t)!,
      transparentWhite75: Color.lerp(transparentWhite75, other.transparentWhite75, t)!,
      transparentWhite60: Color.lerp(transparentWhite60, other.transparentWhite60, t)!,
      transparentWhite50: Color.lerp(transparentWhite50, other.transparentWhite50, t)!,
      transparentWhite40: Color.lerp(transparentWhite40, other.transparentWhite40, t)!,
      transparentWhite25: Color.lerp(transparentWhite25, other.transparentWhite25, t)!,
      transparentWhite10: Color.lerp(transparentWhite10, other.transparentWhite10, t)!,
      modalBaseBg: Color.lerp(modalBaseBg, other.modalBaseBg, t)!,
      // Sub-themes don't support lerp yet — swap at midpoint.
      iconColorTheme: t < 0.5 ? iconColorTheme : other.iconColorTheme,
      borderColorTheme: t < 0.5 ? borderColorTheme : other.borderColorTheme,
      textColorTheme: t < 0.5 ? textColorTheme : other.textColorTheme,
      bgColorTheme: t < 0.5 ? bgColorTheme : other.bgColorTheme,
    );
  }

  /// Default (dark-mode) colour theme.
  static AppColorTheme defaultColors() {
    return AppColorTheme(
      grey: ColorPrimitives.neutral400,
      grey900: ColorPrimitives.neutral800,
      grey300: ColorPrimitives.neutral400,
      grey100: ColorPrimitives.neutral100,
      shimmeringBackground: const Color(0xFFE8EAEB),
      scaffoldBackground: ColorPrimitives.neutralBlack,
      appAccentColor: ColorPrimitives.brand400,
      white: ColorPrimitives.neutralWhite,
      black: const Color(0xFF000000),
      transparentWhite75: Colors.white.withValues(alpha: 0.75),
      transparentWhite60: Colors.white.withValues(alpha: 0.6),
      transparentWhite50: Colors.white.withValues(alpha: 0.5),
      transparentWhite40: Colors.white.withValues(alpha: 0.4),
      transparentWhite25: Colors.white.withValues(alpha: 0.25),
      transparentWhite10: Colors.white.withValues(alpha: 0.1),
      modalBaseBg: ColorPrimitives.neutral800,
      iconColorTheme: IconColorTheme(),
      borderColorTheme: BorderColorTheme(),
      textColorTheme: TextColorTheme(),
      bgColorTheme: BgColorTheme(),
    );
  }
}



abstract class AppColors {
  static const Color grey = Color(0xff777777);
  static const Color grey900 = Color(0xff2E2E2E);
  static const Color grey300 = Color(0xff8B949A);
  static const Color grey100 = Color(0xfff1f2f3);
  static const Color shimmeringBackground = Color(0xffE8EAEB);
  static const Color scaffoldBackground = Color(0XFF0F0F0F);
  static const Color appAccentColor = Color.fromRGBO(236, 28, 47, 1);
  static const Color primaryButtonBgRed = Color.fromRGBO(236, 28, 47, 1);
  static const Color primaryButtonBgWhite = Colors.white;
  static const Color buttonTextBlack = Color.fromRGBO(64, 81, 91, 1);
  static const Color modalBaseBg = Color.fromRGBO(46, 46, 46, 1);
  static const Color red50 = Color(0xffF5908F);
  static const Color green50 = Color(0xff80CEBD);
  static const Color transparent = Colors.transparent;
  static const Color white = Colors.white;
  static const Color redDander = Color(0xffEF446E);
  static const Color darkRed = Color(0xffC41944);
  static const Color green = Color(0xff067C64);
  static const Color greyLight = Color(0xffADADAD);
  static const Color grey200 = Color(0xff5C5C5C);
  static const Color textBlack = Color(0xff0F0F0F);
  static const Color darkBlack = Color(0xff1E1E1E);
  static const Color black = Colors.black;
  static const Color greyDark = Color(0xFF12141C);
  static const Color gradientRingRedColor = Color(0xFFEC2224);
  static const Color gradientRingPurpleColor = Color(0xFF636EFF);
}
