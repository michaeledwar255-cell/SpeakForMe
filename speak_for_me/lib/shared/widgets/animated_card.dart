import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AnimatedCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final BorderRadius borderRadius;

  const AnimatedCard({
    super.key,
    required this.child,
    required this.onTap,
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
  });

  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard> {
  double _scale = 1;

  void _tapDown(TapDownDetails details) {
    setState(() {
      _scale = 0.96;
    });
  }

  void _tapCancel() {
    setState(() {
      _scale = 1;
    });
  }

  void _tapUp(TapUpDetails details) async {
    setState(() {
      _scale = 1;
    });

    await HapticFeedback.selectionClick();

    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _scale,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: widget.borderRadius,
          splashColor: Theme.of(context).primaryColor.withValues(alpha: 0.15),
          highlightColor: Colors.transparent,
          onTap: () {},
          onTapDown: _tapDown,
          onTapCancel: _tapCancel,
          onTapUp: _tapUp,
          child: widget.child,
        ),
      ),
    );
  }
}
