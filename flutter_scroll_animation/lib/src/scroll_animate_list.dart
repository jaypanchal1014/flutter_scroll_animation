import 'package:flutter/material.dart';
import 'package:flutter_scroll_animation/src/enums.dart';
import 'package:flutter_scroll_animation/src/scroll_animated.dart';

class ScrollAnimateList extends StatelessWidget {
  final int itemCount;

  final IndexedWidgetBuilder itemBuilder;

  final ScrollAnimation animation;

  final Duration duration;

  final Duration interval;

  final Curve curve;

  final bool animateOnce;

  final double visibilityThreshold;

  final Axis scrollDirection;

  final EdgeInsetsGeometry? padding;

  final ScrollController? controller;

  final ScrollPhysics? physics;

  final bool shrinkWrap;

  const ScrollAnimateList({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.animation = ScrollAnimation.fadeUp,
    this.duration = const Duration(milliseconds: 500),
    this.interval = const Duration(milliseconds: 80),
    this.curve = Curves.easeOutCubic,
    this.animateOnce = true,
    this.visibilityThreshold = 0.1,
    this.scrollDirection = Axis.vertical,
    this.padding,
    this.controller,
    this.physics,
    this.shrinkWrap = false,
  }) : assert(
         visibilityThreshold >= 0 && visibilityThreshold <= 1,
         'visibilityThreshold must be between 0 and 1',
       );
              
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: controller,
      physics: physics,
      shrinkWrap: shrinkWrap,
      scrollDirection: scrollDirection,
      padding: padding,
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return ScrollAnimate(
          animation: animation,
          duration: duration,
          delay: _itemDelay(index),
          curve: curve,
          animateOnce: animateOnce,
          visibilityThreshold: visibilityThreshold,
          child: itemBuilder(context, index),
        );
      },
    );
  }

  Duration _itemDelay(int index) {
    final staggerIndex = index % 6;

    return Duration(milliseconds: interval.inMilliseconds * staggerIndex);
  }
}
