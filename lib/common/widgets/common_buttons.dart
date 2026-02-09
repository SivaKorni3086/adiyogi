import 'dart:async';

import 'package:adiyogi/common/extensions/build_context_extensions.dart';
import 'package:adiyogi/common/themes/color_themes/app_colors.dart';
import 'package:adiyogi/common/widgets/app_text/app_text.dart';
import 'package:adiyogi/common/widgets/pressable.dart';
import 'package:adiyogi/common/widgets/svg_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_auto_size_text/flutter_auto_size_text.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

const double _buttonHeight = 56;
const double _buttonHeightMedium = 45;
const double _buttonHeightSmall = 30;
const double _iconButtonHeightSmall = 28;

enum PrimaryButtonColorVariant { white, red, blue, redPink }

enum AppButtonVariant {
  primary,
  brand,
  secondary,
  transparent,
  special,
  verified,
  opaque
}

enum AppButtonSize { big, medium, small }

BoxDecoration _getBoxDecoration(
    BuildContext context, bool isDisabled, AppButtonVariant buttonVariant) {
  final color = isDisabled
      ? context.bgColorTheme.defaultSecondary.withValues(alpha: 0.4)
      : buttonVariant == AppButtonVariant.primary
          ? context.bgColorTheme.neutralPrimary
          : buttonVariant == AppButtonVariant.brand
              ? context.bgColorTheme.brandIshaOrange
              : buttonVariant == AppButtonVariant.verified
                  ? context.bgColorTheme.secondaryBluePrimary
                  : buttonVariant == AppButtonVariant.opaque
                      ? context.bgColorTheme.defaultSecondary.withValues(alpha: 0.4)
                      : buttonVariant == AppButtonVariant.special
                          ? null
                          : Colors.transparent;
  final border = buttonVariant == AppButtonVariant.secondary
      ? Border.all(color: context.borderColorTheme.defaultSecondary)
      : null;
  final gradient = buttonVariant == AppButtonVariant.special
      ? const LinearGradient(
          colors: [Color(0xFFEC2224), Color(0xFF636EFF)],
          begin: Alignment(-0.96, -0.28),
          end: Alignment(0.96, 0.28),
          stops: [0.0, 1.0],
        )
      : null;
  return BoxDecoration(
    color: color,
    borderRadius: const BorderRadius.all(Radius.circular(100)),
    border: border,
    gradient: gradient,
  );
}

/// Helper to get the text style based on state and size
TextStyle _getTextStyle(BuildContext context, bool isDisabled,
    AppButtonVariant buttonVariant, AppButtonSize buttonSize) {
  final baseColor = isDisabled
      ? Colors.grey.shade400
      : buttonVariant == AppButtonVariant.primary
          ? context.textColorTheme.onNeutral
          : buttonVariant == AppButtonVariant.secondary
              ? context.textColorTheme.defaultSecondary
              : context.textColorTheme.defaultPrimary;
  switch (buttonSize) {
    case AppButtonSize.big:
      return context.textTheme.labelBig.copyWith(color: baseColor);
    case AppButtonSize.medium:
      return context.textTheme.labelBase.copyWith(color: baseColor);
    case AppButtonSize.small:
      return context.textTheme.labelSmall.copyWith(color: baseColor);
    default:
      return context.textTheme.labelBig.copyWith(color: baseColor);
  }
}

/// Optimized and cleaned AppButton following project conventions
class AppButton extends HookConsumerWidget {
  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.maxLines,
    this.buttonVariant = AppButtonVariant.primary,
    this.buttonSize = AppButtonSize.big,
    this.isDisabled = false,
    this.rightIcon,
    this.padding = const EdgeInsets.symmetric(vertical: 0.0, horizontal: 16.0),
    this.width = double.infinity,
    this.textStyle,
    this.hideLoaderOnAsyncCall = false,
    this.leftIcon,
    this.isLoading = false,
    this.height,
    this.isWide = true,
    this.textColor,
    this.rightIconSpacing = 10,
    this.leftIconSpacing = 10,
    this.richText,
  });
  final AppButtonVariant buttonVariant;
  final AppButtonSize? buttonSize;
  final String? text;
  final VoidCallback onPressed;
  final int? maxLines;
  final bool isDisabled;
  final EdgeInsets padding;
  final double width;
  final TextStyle? textStyle;
  // this is added to conditionally nullify the loading indicator of spressable
  final bool? hideLoaderOnAsyncCall;
  final Widget? rightIcon;
  final Widget? leftIcon;
  final bool isLoading;
  final double? height;
  final bool isWide;
  final Color? textColor;
  final double? rightIconSpacing;
  final double? leftIconSpacing;
  final TextSpan? richText;

  @override
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SPressable(
      asyncOptions: AsyncPressOptions(
        showLoader: hideLoaderOnAsyncCall ?? false ? false : true,
      ),
      enableHapticFeedback: !isDisabled,
      onPressed: isDisabled ? null : onPressed,
      child: Container(
        padding: padding,
        width: isWide ? width : null,
        decoration: _getBoxDecoration(context, isDisabled, buttonVariant),
        height: height ??
            (buttonSize == AppButtonSize.big
                ? _buttonHeight
                : buttonSize == AppButtonSize.medium
                    ? _buttonHeightMedium
                    : _buttonHeightSmall),
        child: isLoading
            ? Center(
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      context.colorTheme.white,
                    ),
                  ),
                ),
              )
            : Row(
                mainAxisSize: isWide ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (leftIcon != null) ...[
                    leftIcon!,
                    SizedBox(
                      width: leftIconSpacing,
                    ),
                  ],
                  Flexible(
                    child: richText != null
                        ? AutoSizeText.rich(
                            richText!,
                            style: textStyle ??
                                _getTextStyle(
                                    context, isDisabled, buttonVariant, buttonSize!),
                            maxLines: maxLines ?? 1,
                          )
                        : AutoSizeText(
                            text ?? '',
                            style: textStyle ??
                                _getTextStyle(
                                    context, isDisabled, buttonVariant, buttonSize!),
                            maxLines: maxLines ?? 1,
                          ),
                  ),
                  if (rightIcon != null) ...[
                    SizedBox(
                      width: rightIconSpacing,
                    ),
                    rightIcon!
                  ],
                ],
              ),
      ),
    );
  }
}

class AppIconButton extends HookConsumerWidget {
  const AppIconButton({
    super.key,
    this.icon,
    this.size,
    this.onPressed,
    this.padding = const EdgeInsets.all(8),
    this.color = Colors.white,
    this.svgAsset,
    this.removeBackgroundDecoration,
    this.containerSize,
    this.containerColor,
    this.isDisabled,
    this.iconBuilder,
    this.buttonSize = AppButtonSize.small,
    this.buttonVariant = AppButtonVariant.opaque,
  }) : assert(
          icon != null || svgAsset != null || iconBuilder != null,
          'Either icon, svgAsset, or iconBuilder must be provided',
        );

  final IconData? icon;
  final double? size;
  final VoidCallback? onPressed;
  final EdgeInsets padding;
  final Color? color;
  final String? svgAsset;
  final bool? removeBackgroundDecoration;
  final double? containerSize;
  final Color? containerColor;
  final AppButtonSize? buttonSize;
  final AppButtonVariant? buttonVariant;
  final bool? isDisabled;
  final Widget Function(BuildContext context)? iconBuilder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SPressable(
      onPressed: isDisabled ?? false ? null : onPressed,
      child: Padding(
        padding: padding,
        child: Container(
          decoration: BoxDecoration(
            color: containerColor ??
                (buttonVariant == AppButtonVariant.primary
                    ? context.bgColorTheme.neutralPrimary
                    : buttonVariant == AppButtonVariant.brand
                        ? context.bgColorTheme.brandIshaOrange
                        : buttonVariant == AppButtonVariant.verified
                            ? context.bgColorTheme.secondaryBluePrimary
                            : buttonVariant == AppButtonVariant.opaque
                                ? context.bgColorTheme.defaultSecondary
                                    .withValues(alpha: 0.4)
                                : buttonVariant == AppButtonVariant.special
                                    ? null
                                    : Colors.transparent),
            borderRadius: BorderRadius.all(
              Radius.circular(100),
            ),
            gradient: buttonVariant == AppButtonVariant.special
                ? const LinearGradient(
                    colors: [
                      Color(0xFFEC2224),
                      Color(0xFF636EFF),
                    ],
                    begin: Alignment(-0.96, -0.28),
                    end: Alignment(0.96, 0.28),
                    stops: [0.0, 1.0],
                  )
                : null,
          ),
          height: containerSize ??
              (buttonSize == AppButtonSize.big
                  ? _buttonHeight
                  : buttonSize == AppButtonSize.medium
                      ? _buttonHeightMedium
                      : _iconButtonHeightSmall),
          width: containerSize ??
              (buttonSize == AppButtonSize.big
                  ? _buttonHeight
                  : buttonSize == AppButtonSize.medium
                      ? _buttonHeightMedium
                      : _iconButtonHeightSmall),
          child: iconBuilder != null
              ? iconBuilder!(context)
              : svgAsset != null
                  ? Center(
                      child: SSvgAssetPicture(
                        svgAsset!,
                        height: size ?? 24,
                        color: color!,
                      ),
                    )
                  : Icon(
                      icon,
                      size: size ?? 24,
                      color: color,
                    ),
        ),
      ),
    );
  }
}

class CustomOutlinedButtonWithIcon extends HookConsumerWidget {
  const CustomOutlinedButtonWithIcon(
      {super.key,
      required this.text,
      required this.onPressed,
      this.icon,
      this.svgImg,
      this.isDisabled = false,
      this.useOriginalColor = true,
      this.color = Colors.white,
      this.iconColor = Colors.white,
      this.padding = const EdgeInsets.only(left: 15, right: 15, top: 12, bottom: 12),
      this.textStyle});

  final String? text;
  final IconData? icon;
  final String? svgImg;
  final VoidCallback onPressed;
  final bool isDisabled;
  final Color color;
  final Color iconColor;
  final bool useOriginalColor;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SPressable(
      onPressed: onPressed,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          border: Border.all(
            color: color,
            width: 1,
          ),
          borderRadius: const BorderRadius.all(
            Radius.circular(100),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null)
              Icon(
                icon,
                color: iconColor,
              ),
            if (svgImg != null)
              SSvgAssetPicture(
                svgImg.toString(),
                useOriginalColor: useOriginalColor,
                color: iconColor,
                // height: 220,
              ),
            const Gap(10),
            SText(
              text ?? '',
              style: textStyle ??
                  context.textTheme.labelXS.copyWith(color: context.colorTheme.white),
            ),
          ],
        ),
      ),
    );
  }
}

class PrimaryProgressButton extends HookConsumerWidget {
  const PrimaryProgressButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.maxLines,
    this.colorVariant = PrimaryButtonColorVariant.white,
    this.isDisabled = false,
    this.icon,
    this.height = _buttonHeight,
    this.padding = const EdgeInsets.symmetric(vertical: 0.0, horizontal: 16.0),
    this.width = double.infinity,
    this.textStyle,
    this.hideLoaderOnAsyncCall = false,
    this.leftIcon,
  });
  final PrimaryButtonColorVariant colorVariant;
  final String? text;
  final VoidCallback onPressed;
  final int? maxLines;
  final bool isDisabled;
  final Icon? icon;
  final double height;
  final EdgeInsets padding;
  final double width;
  final TextStyle? textStyle;
  // this is added to conditionally nullify the loading indicator of spressable
  final bool? hideLoaderOnAsyncCall;
  final Widget? leftIcon;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = useState(0.0);
    final isAnimating = useState(false);
    final timer = useRef<Timer?>(null);

    void startProgress() {
      if (isAnimating.value) return;

      progress.value = 0.0;
      isAnimating.value = true;

      const totalDuration = 4.0; // seconds
      const tick = 0.02; // 50ms
      int ticks = (totalDuration / tick).round();

      timer.value = Timer.periodic(
        Duration(milliseconds: (tick * 1000).toInt()),
        (t) {
          progress.value += 1 / ticks;
          if (progress.value >= 1.0) {
            progress.value = 1.0;
            isAnimating.value = false;
            t.cancel();
            onPressed();
          }
        },
      );
    }

    useEffect(() {
      startProgress();
      return () {
        timer.value?.cancel(); // Dispose timer when widget is removed
      };
    }, []);

    return SPressable(
      onPressed: onPressed,
      child: Stack(
        children: [
          Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color: AppColors.white.withOpacity(0.5),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: LinearProgressIndicator(
                value: isAnimating.value ? progress.value : 0.0,
                backgroundColor: AppColors.white.withOpacity(0.2),
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.white),
              ),
            ),
          ),
          Container(
            padding: padding,
            width: width,
            decoration: BoxDecoration(
              color: isAnimating.value ? AppColors.transparent : AppColors.white,
              borderRadius: const BorderRadius.all(
                Radius.circular(100),
              ),
            ),
            height: height,
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (leftIcon != null) ...[leftIcon!],
                  Flexible(
                    child: AutoSizeText(
                      text ?? '',
                      style: textStyle ??
                          context.textTheme.labelBig.copyWith(
                            color: isDisabled
                                ? Colors.grey.shade400
                                : colorVariant == PrimaryButtonColorVariant.white
                                    ? context.textColorTheme.onNeutral
                                    : Colors.white,
                          ),
                      maxLines: maxLines ?? 1,
                    ),
                  ),
                  if (icon != null) ...[const SizedBox(width: 14), icon!],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
