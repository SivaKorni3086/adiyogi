import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
  import 'package:hooks_riverpod/hooks_riverpod.dart';
  import 'package:adiyogi/common/widgets/loader.dart';

/// Configuration for async press behavior.
class AsyncPressOptions {
  /// If true (default), ignore subsequent presses while an async task is running.
  final bool ignorePress;

  /// If true (default), show a loader when the async task is running.
  final bool showLoader;

  /// Optional custom loader builder. If null, a default loader
  /// is used and overlaid at the center of the child.
  final WidgetBuilder? loaderBuilder;

  const AsyncPressOptions({
    this.ignorePress = true,
    this.showLoader = true,
    this.loaderBuilder,
  });
}

/// Gives a press effect to the child widget when pressed (reduce opacity and scale down).
/// Also optionally handles async press via [handleAsyncOnPress] and [asyncOptions].
class SPressable extends HookConsumerWidget {
  /// Callback invoked on tap. If [handleAsyncOnPress] is true, this callback
  /// is treated as an async function that blocks subsequent presses if
  /// [asyncOptions.ignorePress] is true, and optionally shows a loader if
  /// [asyncOptions.showLoader] is true.
  final FutureOr<void> Function()? onPressed;

  /// The widget to render inside [SPressable].
  final Widget child;

  /// Controls the opacity when pressed (if [disablePressEffect] is false).
  final double pressedOpacity;

  /// If true, disables both the fade & scale press effect (animation).
  final bool disablePressEffect;

  /// If true, disables the scale effect only, but keeps the fade effect.
  final bool disableScaleEffect;

  /// For advanced gesture recognition. If null, defaults to `deferToChild`.
  final HitTestBehavior? gestureBehavior;

  /// Optional override to handle the tap down event.
  final void Function(TapDownDetails details)? onTapDown;

  /// Optional override to handle the tap up event.
  final void Function(TapUpDetails details)? onTapUp;

  /// If true, triggers a light haptic feedback on tap.
  final bool enableHapticFeedback;

  /// If true (default), processes [onPressed] as an async call, ignoring subsequent
  /// presses and optionally showing a loader depending on [asyncOptions].
  final bool handleAsyncOnPress;

  /// Configuration for how we handle async presses:
  ///  - ignorePress: Ignore subsequent presses while in progress
  ///  - showLoader: Overlay the loader while in progress
  ///  - loaderBuilder: Custom loader widget builder
  final AsyncPressOptions? asyncOptions;

  const SPressable({
    super.key,
    this.onPressed,
    required this.child,
    this.gestureBehavior,
    this.onTapDown,
    this.onTapUp,
    this.disablePressEffect = false,
    this.enableHapticFeedback = false,
    this.disableScaleEffect = false,
    this.pressedOpacity = 0.6,
    this.handleAsyncOnPress = true,
    this.asyncOptions,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Track whether an async call is currently in progress
    final isInProgress = useState(false);

    // For the press (scale & opacity) animation
    final scaleOpacityValue = useState<(double, double)>((1.0, 1.0));

    // Extract async options or use defaults
    final ignorePress = asyncOptions?.ignorePress ?? true;
    final showLoader = asyncOptions?.showLoader ?? true;
    final loaderBuilder = asyncOptions?.loaderBuilder;

    void startPressAnimation() {
      scaleOpacityValue.value = (disableScaleEffect ? 1.0 : 0.95, pressedOpacity);
    }

    void undoPressAnimation() {
      scaleOpacityValue.value = (1.0, 1.0);
    }

    Future<void> handleTap() async {
      if (enableHapticFeedback) {
        HapticFeedback.lightImpact();
      }
      if (handleAsyncOnPress) {
        try {
          isInProgress.value = true;
          await onPressed?.call();
        } finally {
          if (context.mounted) {
            isInProgress.value = false;
          }
        }
      } else {
        onPressed?.call();
      }
    }

    // If we have a custom loader builder, use that to build the loader.
    // Otherwise, overlay a default loader in the center of the existing child.
    Widget effectiveChild;
    if (handleAsyncOnPress && isInProgress.value && showLoader) {
      if (loaderBuilder != null) {
        // If a custom loader is provided, we show it alone (the user is responsible for layout).
        effectiveChild = loaderBuilder(context);
      } else {
        // Default loader overlaid at the center of the child
        effectiveChild = Stack(
          alignment: Alignment.center,
          children: [
            // The child stays in the background; you can optionally adjust its opacity if you want
            child.animate().custom(builder: (context, animation, child) {
              return Opacity(
                opacity: pressedOpacity,
                child: child,
              );
            }),
            const SizedBox(
              height: 24,
              width: 24,
              child: AppLoader(),
            ),
          ],
        );
      }
    } else {
      // Normal state
      effectiveChild = child;
    }

    // Should we ignore the press altogether (tapDown, tapUp, onTap) if in progress?
    final shouldIgnorePress = isInProgress.value && ignorePress;

    return GestureDetector(
      behavior: gestureBehavior,
      onTapDown: shouldIgnorePress
          ? null
          : (details) {
              onTapDown?.call(details);
              if (!disablePressEffect) startPressAnimation();
            },
      onTapUp: shouldIgnorePress
          ? null
          : (details) {
              onTapUp?.call(details);
              if (!disablePressEffect) undoPressAnimation();
            },
      onTapCancel: shouldIgnorePress
          ? null
          : () {
              undoPressAnimation();
            },
      onTap: shouldIgnorePress
          ? null
          : () {
              handleTap();
            },
      child: AnimatedScale(
        duration: 100.ms,
        alignment: const Alignment(0, 0.5),
        scale: scaleOpacityValue.value.$1,
        child: AnimatedOpacity(
          duration: 100.ms,
          opacity: scaleOpacityValue.value.$2,
          child: effectiveChild,
        ),
      ),
    );
  }
}
