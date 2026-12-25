import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CarPlugIcon extends DrawIconBase {
  const CarPlugIcon({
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
      ..moveTo(11.916, 17)
      ..lineTo(15, 17),
    Path()
      ..moveTo(19, 17)
      ..lineTo(21, 17)
      ..arcToPoint(const Offset(22, 16),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(22, 13)
      ..arcToPoint(const Offset(20.5, 11.1),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(16, 10),
          radius: const Radius.circular(112), clockwise: false)
      ..arcToPoint(const Offset(13.8, 7.7),
          radius: const Radius.circular(109), clockwise: false)
      ..cubicTo(13.3, 7.3, 12.7, 7, 12, 7)
      ..lineTo(5, 7)
      ..arcToPoint(const Offset(4.287, 7.2),
          radius: const Radius.circular(1.4), clockwise: false),
    Path()
      ..moveTo(3, 13)
      ..lineTo(7, 13)
      ..arcToPoint(const Offset(8, 14), radius: const Radius.circular(1))
      ..lineTo(8, 16)
      ..arcToPoint(const Offset(6, 18), radius: const Radius.circular(2))
      ..lineTo(4, 18)
      ..arcToPoint(const Offset(2, 16), radius: const Radius.circular(2))
      ..lineTo(2, 14)
      ..arcToPoint(const Offset(3, 13), radius: const Radius.circular(1))
      ..lineTo(3, 11),
    Path()
      ..moveTo(5, 21)
      ..lineTo(5, 18),
    Path()
      ..moveTo(7, 13)
      ..lineTo(7, 11),
    Path()..addOval(Rect.fromCircle(center: const Offset(17, 17), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Charging plug lifts toward the car';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(0, -1.6 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
