import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquirrelIcon extends DrawIconBase {
  const SquirrelIcon({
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
      ..moveTo(15.236, 22)
      ..arcToPoint(const Offset(13.036, 17),
          radius: const Radius.circular(3), clockwise: false),
    Path()
      ..moveTo(16, 20)
      ..arcToPoint(const Offset(19, 17), radius: const Radius.circular(3))
      ..lineTo(20, 17)
      ..arcToPoint(const Offset(22, 15),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 13)
      ..arcToPoint(const Offset(18, 9),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(18, 4),
    Path()
      ..moveTo(18, 13)
      ..lineTo(18.01, 13),
    Path()
      ..moveTo(18, 6)
      ..arcToPoint(const Offset(14, 10),
          radius: const Radius.circular(4), clockwise: false)
      ..arcToPoint(const Offset(7, 17),
          radius: const Radius.circular(7), clockwise: false)
      ..cubicTo(7, 12, 11, 12, 11, 6.5)
      ..arcToPoint(const Offset(2, 6.5),
          radius: const Radius.circular(4.5), largeArc: true, clockwise: false)
      ..arcToPoint(const Offset(7, 6.5),
          radius: const Radius.circular(2.5), clockwise: false)
      ..cubicTo(7, 10, 3, 11, 3, 17)
      ..cubicTo(3, 19.8, 5.2, 22, 8, 22)
      ..lineTo(18, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Squirrel blinks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.95 * pulse));
    canvas.drawPath(_paths[2], paint);
  }
}
