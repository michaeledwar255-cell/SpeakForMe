import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../services/app_settings_service.dart';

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

class _AnimatedCardState extends State<AnimatedCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
      lowerBound: 0.94,
      upperBound: 1.03,
      value: 1,
    );
  }

  Future<void> _animate() async {
    final settings = AppSettingsService.instance;

    if (settings.vibrationEnabled) {
      await HapticFeedback.selectionClick();
    }

    await _controller.animateTo(0.94, curve: Curves.easeOut);

    await _controller.animateTo(1.03, curve: Curves.easeOutBack);

    await _controller.animateTo(1, curve: Curves.easeOut);

    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _controller,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: widget.borderRadius,
          splashColor: Theme.of(context).primaryColor.withValues(alpha: .15),
          highlightColor: Colors.transparent,
          onTap: _animate,
          child: widget.child,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
