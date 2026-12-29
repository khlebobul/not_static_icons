import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MotorbikeIcon extends DrawIconBase {
  const MotorbikeIcon({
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
      ..moveTo(18, 14)
      ..lineTo(17, 11),
    Path()
      ..moveTo(3, 9)
      ..lineTo(9, 11)
      ..arcToPoint(const Offset(11, 9), radius: const Radius.circular(2))
      ..lineTo(13, 9)
      ..arcToPoint(const Offset(14.99, 10.81),
          radius: const Radius.circular(2)),
    Path()
      ..moveTo(8, 17)
      ..lineTo(11, 17)
      ..arcToPoint(const Offset(12, 16),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(18, 10), radius: const Radius.circular(6))
      ..arcToPoint(const Offset(19, 9),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(19, 8.25)
      ..arcToPoint(const Offset(17, 5),
          radius: const Radius.circular(5), clockwise: false),
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 17), radius: 3)),
    Path()..addOval(Rect.fromCircle(center: const Offset(5, 17), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Suspension dips over the wheels';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(0, 1.4 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
