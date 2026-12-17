import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BowlingIcon extends DrawIconBase {
  const BowlingIcon({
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
      ..moveTo(10, 14)
      ..lineTo(10.01, 14),
    Path()
      ..moveTo(11.09, 6.07)
      ..arcToPoint(const Offset(11.41, 21.88),
          radius: const Radius.circular(8), largeArc: true, clockwise: false),
    Path()
      ..moveTo(15, 5)
      ..cubicTo(15, 6.5, 16, 7, 16, 9)
      ..cubicTo(16, 11, 14, 13, 14, 16)
      ..cubicTo(14, 19.057, 15.11, 20.945, 15.633, 21.666)
      ..arcToPoint(const Offset(16.329, 22),
          radius: const Radius.circular(0.85), clockwise: false)
      ..lineTo(19.586, 22)
      ..arcToPoint(const Offset(20.266, 21.685),
          radius: const Radius.circular(0.85), clockwise: false)
      ..cubicTo(20.812, 20.98, 22, 19.084, 22, 16)
      ..cubicTo(22, 13, 20, 11, 20, 9)
      ..cubicTo(20, 7, 21, 6.5, 21, 5)
      ..arcToPoint(const Offset(15, 5),
          radius: const Radius.circular(3), clockwise: false),
    Path()
      ..moveTo(16, 9)
      ..lineTo(20, 9),
    Path()
      ..moveTo(6, 13)
      ..lineTo(6.01, 13),
    Path()
      ..moveTo(9, 10)
      ..lineTo(9.01, 10),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Finger holes rotate as the ball rolls';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(10, 14);
    canvas.rotate(1.45 * pulse);
    canvas.translate(-10, -14);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
