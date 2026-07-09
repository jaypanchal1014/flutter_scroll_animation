import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_scroll_animation/flutter_scroll_animation.dart';

class ScrollAnimate extends StatefulWidget {
  final Widget child;
  final ScrollAnimation animation;
  final Duration duration;
  final Duration delay;
  final Curve curve;
  final bool animateOnce;
  final double visibilityThreshold;           
  const ScrollAnimate({
    super.key,
    required this.child,
    this.animation = ScrollAnimation.fadeUp,
    this.duration = const Duration(milliseconds: 500),
    this.delay = Duration.zero,
    this.curve = Curves.easeOutCubic,
    this.animateOnce = true,
    this.visibilityThreshold = 0.1,
  }) : assert(
         visibilityThreshold >= 0 && visibilityThreshold <= 1,
         'visibilityThreshold must be between 0 and 1',
       );

  @override
  State<ScrollAnimate> createState() {
    return _ScrollAnimateState();
  }
}

class _ScrollAnimateState extends State<ScrollAnimate>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  final GlobalKey _childKey = GlobalKey();
  ScrollPosition? _scrollPosition;
  Timer? _delayTimer;
  bool _hasAnimated = false;
  bool _listenerAttached = false;
  bool _visibilityCheckScheduled = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _createAnimations();
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _attachScrollListener();
    _scheduleVisibilityCheck();
  }
  void _createAnimations() {
    final curvedAnimation = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );
    _opacityAnimation = Tween<double>(
      begin: _usesOpacity ? 0 : 1,
      end: 1,
    ).animate(curvedAnimation);
    _slideAnimation = Tween<Offset>(
      begin: getAnimationOffset(widget.animation),
      end: Offset.zero,
    ).animate(curvedAnimation);
    _scaleAnimation = Tween<double>(
      begin: _initialScale,
      end: 1,
    ).animate(curvedAnimation);
  }                               
  bool get _usesOpacity {
    switch (widget.animation) {
      case ScrollAnimation.fade:
      case ScrollAnimation.fadeUp:
      case ScrollAnimation.fadeDown:
      case ScrollAnimation.fadeLeft:
      case ScrollAnimation.fadeRight:
        return true;

      case ScrollAnimation.scale:
      case ScrollAnimation.zoomIn:
      case ScrollAnimation.slideUp:
      case ScrollAnimation.slideDown:
      case ScrollAnimation.slideLeft:
      case ScrollAnimation.slideRight:
        return false;
    }
  }

  double get _initialScale {
    switch (widget.animation) {
      case ScrollAnimation.scale:
        return 0.8;

      case ScrollAnimation.zoomIn:
        return 0.5;

      default:
        return 1;
    }
  }

  void _attachScrollListener() {
    final scrollable = Scrollable.maybeOf(context);

    final newPosition = scrollable?.position;

    if (_scrollPosition == newPosition && _listenerAttached) {
      return;
    }

    _detachScrollListener();

    _scrollPosition = newPosition;

    if (_scrollPosition != null) {
      _scrollPosition!.addListener(_onScroll);

      _listenerAttached = true;
    }
  }

  void _detachScrollListener() {
    if (_listenerAttached) {
      _scrollPosition?.removeListener(_onScroll);
    }

    _listenerAttached = false;
  }

  void _onScroll() {
    _checkVisibility();
  }

  void _scheduleVisibilityCheck() {
    if (_visibilityCheckScheduled) {
      return;
    }

    _visibilityCheckScheduled = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _visibilityCheckScheduled = false;
     
      if (!mounted) {
        return;
      }
     
      _checkVisibility();
    });
  }

  void _checkVisibility() {
    if (!mounted) {
      return;
    }
  
    if (widget.animateOnce && _hasAnimated) {
      return;
    }

    final childContext = _childKey.currentContext;
  
    if (childContext == null) {
      _scheduleVisibilityCheck();
    
      return;
    }

    final renderObject = childContext.findRenderObject();

    if (renderObject is! RenderBox ||
        !renderObject.attached ||
        !renderObject.hasSize) {
      _scheduleVisibilityCheck();

      return;
    }

    final scrollable = Scrollable.maybeOf(childContext);

    if (scrollable == null) {
      _animateIn();

      return;
    }

    final viewport = RenderAbstractViewport.maybeOf(renderObject);

    if (viewport == null) {
      _scheduleVisibilityCheck();

      return;
    }

    final position = scrollable.position;

    if (!position.hasPixels || !position.hasViewportDimension) {
      _scheduleVisibilityCheck();

      return;
    }

    final leadingOffset = viewport.getOffsetToReveal(renderObject, 0).offset;

    final trailingOffset = viewport.getOffsetToReveal(renderObject, 1).offset;

    final itemStart = leadingOffset < trailingOffset
        ? leadingOffset
        : trailingOffset;

    final itemEnd = leadingOffset > trailingOffset
        ? leadingOffset
        : trailingOffset;

    final viewportStart = position.pixels;

    final viewportEnd = viewportStart + position.viewportDimension;

    final visibleStart = itemStart > viewportStart ? itemStart : viewportStart;

    final visibleEnd = itemEnd < viewportEnd ? itemEnd : viewportEnd;

    final itemExtent = itemEnd - itemStart;

    final visibleExtent = visibleEnd > visibleStart
        ? visibleEnd - visibleStart
        : 0.0;

    final visibleFraction = itemExtent <= 0
        ? 0.0
        : (visibleExtent / itemExtent).clamp(0.0, 1.0);

    final isVisible = visibleFraction >= widget.visibilityThreshold;

    if (isVisible) {
      _animateIn();

      return;
    }

    if (!widget.animateOnce) {
      _animateOut();
    }
  }

  void _animateIn() {
    if (_controller.isCompleted ||
        _controller.isAnimating ||
        _hasAnimated ||
        _delayTimer?.isActive == true) {
      return;
    }

    if (widget.delay == Duration.zero) {
      _hasAnimated = true;

      _controller.forward();

      return;
    }

    _delayTimer = Timer(widget.delay, () {
      if (!mounted) {
        return;
      }

      _hasAnimated = true;

      _controller.forward();
    });
  }

  void _animateOut() {
    _delayTimer?.cancel();

    _hasAnimated = false;

    if (_controller.status != AnimationStatus.dismissed) {
      _controller.reverse();
    }
  }

  @override
  void didUpdateWidget(covariant ScrollAnimate oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }

    if (oldWidget.animation != widget.animation ||
        oldWidget.curve != widget.curve) {
      _createAnimations();
    }
  
    if (oldWidget.visibilityThreshold != widget.visibilityThreshold ||
        oldWidget.animateOnce != widget.animateOnce) {
      _scheduleVisibilityCheck();
    }
  }
   
  @override
  void dispose() {
    _delayTimer?.cancel();

    _detachScrollListener();

    _scrollPosition = null;

    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return KeyedSubtree(
      key: _childKey,
      child: FadeTransition(
        opacity: _opacityAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: ScaleTransition(scale: _scaleAnimation, child: widget.child),
        ),
      ),
    );
  }
}
