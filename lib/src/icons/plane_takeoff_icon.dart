import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PlaneTakeoffIcon extends DrawIconBase {
  const PlaneTakeoffIcon({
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
      ..moveTo(2, 22)
      ..lineTo(22, 22),
    Path()
      ..moveTo(6.36, 17.4)
      ..lineTo(4, 17)
      ..lineTo(2, 13)
      ..lineTo(3.1, 12.45)
      ..arcToPoint(const Offset(4.9, 12.45), radius: const Radius.circular(2))
      ..lineTo(5.07, 12.55)
      ..arcToPoint(const Offset(6.87, 12.55),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 12)
      ..lineTo(5, 6)
      ..lineTo(5.9, 5.55)
      ..arcToPoint(const Offset(7.99, 5.75), radius: const Radius.circular(2))
      ..lineTo(12.01, 8.75)
      ..arcToPoint(const Offset(14.11, 8.95),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18.3, 6.89)
      ..arcToPoint(const Offset(20.03, 6.72),
          radius: const Radius.circular(2.4))
      ..lineTo(21, 7)
      ..arcToPoint(const Offset(21.87, 8.99),
          radius: const Radius.circular(1.4))
      ..lineTo(21.49, 9.75)
      ..cubicTo(21.26, 10.21, 20.89, 10.59, 20.42, 10.83)
      ..lineTo(7.58, 17.2)
      ..arcToPoint(const Offset(6.36, 17.38), radius: const Radius.circular(2))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plane climbs';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(0.5 * pulse, -1.2 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
