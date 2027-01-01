import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShrimpOffIcon extends DrawIconBase {
  const ShrimpOffIcon({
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
      ..moveTo(10, 2)
      ..arcToPoint(const Offset(13.227, 3.798),
          radius: const Radius.circular(3.28), clockwise: false)
      ..lineTo(19.397, 3.237)
      ..arcToPoint(const Offset(19.614, 8),
          radius: const Radius.circular(1), largeArc: true)
      ..lineTo(13.5, 8),
    Path()
      ..moveTo(11, 20)
      ..cubicTo(10.5, 20.5, 9.88, 21, 8.5, 21)
      ..arcToPoint(const Offset(8.5, 16), radius: const Radius.circular(1))
      ..lineTo(12, 16)
      ..arcToPoint(const Offset(15.283, 15.183),
          radius: const Radius.circular(7), clockwise: false),
    Path()
      ..moveTo(11, 22)
      ..cubicTo(10.5, 21.5, 9.88, 21, 8.5, 21)
      ..arcToPoint(const Offset(2.87, 17.75),
          radius: const Radius.circular(6.5))
      ..arcToPoint(const Offset(8.106, 8.006),
          radius: const Radius.circular(6.44)),
    Path()
      ..moveTo(18.04, 12.54)
      ..arcToPoint(const Offset(19, 9),
          radius: const Radius.circular(7), clockwise: false)
      ..lineTo(19, 8),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(8, 16)
      ..cubicTo(6, 16, 3.5, 12, 4, 10),
    Path()
      ..moveTo(9.43, 9.33)
      ..arcToPoint(const Offset(10, 16),
          radius: const Radius.circular(8.5), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
