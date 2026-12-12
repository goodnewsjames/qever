import 'package:flutter/widgets.dart';

class DismissNudgeAnimation extends StatefulWidget {
  const DismissNudgeAnimation({
    super.key,
    required this.child,
  });
  final Widget child;
  @override
  State<DismissNudgeAnimation> createState() =>
      _DismissNudgeAnimationState();
}

class _DismissNudgeAnimationState
    extends State<DismissNudgeAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    );

    _shakeAnimation =
        TweenSequence<double>([
          TweenSequenceItem(
            tween: Tween(begin: 0.0, end: -16.0),
            weight: 1,
          ),
          TweenSequenceItem(
            tween: Tween(begin: -16.0, end: 16.0),
            weight: 2,
          ),
          TweenSequenceItem(
            tween: Tween(begin: 16.0, end: -5.0),
            weight: 2,
          ),
          TweenSequenceItem(
            tween: Tween(begin: -5.0, end: 5.0),
            weight: 2,
          ),
          TweenSequenceItem(
            tween: Tween(begin: 5.0, end: 0.0),
            weight: 1,
          ),
        ]).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOut,
          ),
        );

    Future.delayed(Duration(milliseconds: 600), () {
      if (mounted) {
        _animationController.forward();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      child: widget.child,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_shakeAnimation.value, 0),
          child: child,
        );
      },
    );
  }
}
