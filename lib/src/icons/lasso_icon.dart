import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LassoIcon extends DrawIconBase {
  const LassoIcon({
    super.key,
    super.size,
    super.color,
    super.hoverColor,
    super.animationDuration,
    super.strokeWidth,
    super.reverseOnExit,
    super.enableTouchInteraction,
    super.infiniteLoop,
    super.onTap,
    super.interactive,
    super.controller,
  });

  static final _paths = <Path>[
    Path()
      ..moveTo(3.704, 14.467)
      ..arcToPoint(const Offset(6.819, 16.842),
          radius: const Radius.elliptical(10, 8), largeArc: true),
    Path()
      ..moveTo(7, 22)
      ..arcToPoint(const Offset(5, 18.006), radius: const Radius.circular(5)),
    Path()..addOval(Rect.fromCircle(center: const Offset(5, 16), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Loop tightens toward the knot';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(5, 16);
    canvas.scale(1 - 0.22 * pulse);
    canvas.translate(-5, -16);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
