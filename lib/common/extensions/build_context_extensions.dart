import 'package:adiyogi/common/themes/color_themes/background_color_theme.dart';
import 'package:adiyogi/common/themes/color_themes/border_color_theme.dart';
import 'package:adiyogi/common/themes/color_themes/icon_color_theme.dart';
import 'package:adiyogi/common/themes/color_themes/text_color_theme.dart';
import 'package:adiyogi/common/themes/text_themes/app_text_theme.dart';
import 'package:adiyogi/common/themes/color_themes/app_colors.dart';
import 'package:flutter/material.dart';

extension AppBuildContextExtension on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  double get devicePaddingTop => MediaQuery.of(this).viewPadding.top;
  double get devicePaddingBottom => MediaQuery.of(this).viewPadding.bottom;
  double get screenAspectRatio => MediaQuery.of(this).size.aspectRatio;
  double get devicePixelRatio => MediaQuery.of(this).devicePixelRatio;
  ThemeData get theme => Theme.of(this);
  AppTextTheme get textTheme => Theme.of(this).extension<AppTextTheme>()!;
  AppColorTheme get colorTheme => Theme.of(this).extension<AppColorTheme>()!;
  TextColorTheme get textColorTheme =>
      Theme.of(this).extension<AppColorTheme>()!.textColorTheme;
  BgColorTheme get bgColorTheme =>
      Theme.of(this).extension<AppColorTheme>()!.bgColorTheme;
  IconColorTheme get iconColorTheme =>
      Theme.of(this).extension<AppColorTheme>()!.iconColorTheme;
  BorderColorTheme get borderColorTheme =>
      Theme.of(this).extension<AppColorTheme>()!.borderColorTheme;
}
