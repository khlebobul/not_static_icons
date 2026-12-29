import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MopIcon extends DrawIconBase {
  const MopIcon({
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
      ..moveTo(10, 22)
      ..cubicTo(12.761, 22, 15, 20.21, 15, 18)
      ..cubicTo(10.58, 18, 10.92, 13, 6.5, 13)
      ..arcToPoint(const Offset(6.5, 22),
          radius: const Radius.circular(1), largeArc: true, clockwise: false)
      ..close()
      ..arcToPoint(const Offset(7, 19), radius: const Radius.circular(3)),
    Path()
      ..moveTo(12.5, 11.5)
      ..lineTo(22, 2),
    Path()
      ..moveTo(6.98, 13.02)
      ..lineTo(9.645, 10.356)
      ..arcToPoint(const Offset(11.355, 10.356),
          radius: const Radius.circular(1.21))
      ..lineTo(13.645, 12.644)
      ..arcToPoint(const Offset(13.645, 14.356),
          radius: const Radius.circular(1.21))
      ..lineTo(11.557, 16.443),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Handle rocks above the mop head';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12.5, 11.5);
    canvas.scale(1 - 0.18 * pulse);
    canvas.translate(-12.5, -11.5);
    canvas.translate(12.5, 11.5);
    canvas.rotate(0.18 * pulse);
    canvas.translate(-12.5, -11.5);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
