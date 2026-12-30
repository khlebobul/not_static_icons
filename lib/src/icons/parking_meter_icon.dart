import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ParkingMeterIcon extends DrawIconBase {
  const ParkingMeterIcon({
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
      ..moveTo(11, 15)
      ..lineTo(13, 15),
    Path()
      ..moveTo(12, 12)
      ..lineTo(12, 15),
    Path()
      ..moveTo(12, 19)
      ..lineTo(12, 22),
    Path()
      ..moveTo(15.282, 19)
      ..arcToPoint(const Offset(16.23, 18.32),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(18.6, 11.332)
      ..arcToPoint(const Offset(5.4, 11.332),
          radius: const Radius.circular(7), largeArc: true, clockwise: false)
      ..lineTo(7.77, 18.32)
      ..arcToPoint(const Offset(8.718, 19),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(9, 9)
      ..arcToPoint(const Offset(15, 9),
          radius: const Radius.circular(3), largeArc: true),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Meter indicator swings';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 15);
    canvas.rotate(0.43 * pulse);
    canvas.translate(-12, -15);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
