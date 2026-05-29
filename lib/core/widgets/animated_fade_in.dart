import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedFadeIn extends StatelessWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset offset;

  const AnimatedFadeIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 600),
    this.offset = const Offset(0, 20),
  });

  @override
  Widget build(BuildContext context) {
    return child
        .animate(delay: delay)
        .fadeIn(duration: duration, curve: Curves.easeOutCubic)
        .slide(begin: offset, duration: duration, curve: Curves.easeOutCubic);
  }
}

extension ListAnimatedExtension on List<Widget> {
  List<Widget> animateStaggered({
    Duration startDelay = Duration.zero,
    Duration interval = const Duration(milliseconds: 100),
  }) {
    return asMap().entries.map((entry) {
      return AnimatedFadeIn(
        delay: startDelay + (interval * entry.key),
        child: entry.value,
      );
    }).toList();
  }
}
