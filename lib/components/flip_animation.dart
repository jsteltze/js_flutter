import 'dart:math';

import 'package:material_ui/material_ui.dart';

class FlipAnimation extends StatelessWidget {
  final Widget child;

  const FlipAnimation({super.key, required this.child});

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: Duration(milliseconds: 500),
    transitionBuilder: (child, animation) {
      final rotate = Tween(begin: pi, end: 0.0).animate(animation);
      return AnimatedBuilder(
        animation: rotate,
        child: child,
        builder: (context, child) {
          final isUnder = true;
          var tilt = (animation.value - 0.5).abs() - 0.5;
          tilt *= isUnder ? -0.003 : 0.003;
          final angle = isUnder ? min(rotate.value, pi / 2) : rotate.value;
          return Transform(
            transform: Matrix4.rotationY(angle)..setEntry(3, 0, tilt),
            alignment: Alignment.center,
            child: child,
          );
        },
      );
    },
    child: child,
  );
}
