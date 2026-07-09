import 'package:flutter/material.dart';
import 'package:flutter_scroll_animation/src/enums.dart';

Offset getAnimationOffset(ScrollAnimation animation) {
  switch (animation) {
    case ScrollAnimation.fade:
    case ScrollAnimation.scale:
    case ScrollAnimation.zoomIn:
      return Offset.zero;

    case ScrollAnimation.fadeUp:
      return const Offset(0, 0.15);

    case ScrollAnimation.fadeDown:
      return const Offset(0, -0.15);

    case ScrollAnimation.fadeLeft:
      return const Offset(0.15, 0);

    case ScrollAnimation.fadeRight:
      return const Offset(-0.15, 0);

    case ScrollAnimation.slideUp:
      return const Offset(0, 1);

    case ScrollAnimation.slideDown:
      return const Offset(0, -1);

    case ScrollAnimation.slideLeft:
      return const Offset(1, 0);

    case ScrollAnimation.slideRight:
      return const Offset(-1, 0);
  }
}
