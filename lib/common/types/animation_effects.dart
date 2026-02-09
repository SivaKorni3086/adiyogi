import 'dart:ui';

import 'package:flutter_animate/flutter_animate.dart';

abstract class AnimationEffects {
  static final fireballMovingDownLeft = <Effect>[
    ScaleEffect(begin: const Offset(0.8, 0.8), end: const Offset(1, 1), duration: 500.ms),
    MoveEffect(begin: const Offset(10, -10), end: const Offset(0, 0), duration: 500.ms)
  ];
}
