import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CartonOffIcon extends DrawIconBase {
  const CartonOffIcon({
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
      ..moveTo(10, 10)
      ..lineTo(5, 10)
      ..lineTo(5, 20)
      ..arcToPoint(const Offset(7, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 22)
      ..arcToPoint(const Offset(19, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 19),
    Path()
      ..moveTo(13, 22)
      ..lineTo(13, 13),
    Path()
      ..moveTo(13.902, 8.245)
      ..lineTo(16, 6)
      ..lineTo(11.657, 6),
    Path()
      ..moveTo(19, 13.343)
      ..lineTo(19, 10)
      ..arcToPoint(const Offset(18.461, 8.633),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16, 6)
      ..lineTo(16, 3)
      ..arcToPoint(const Offset(15, 2),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9, 2)
      ..arcToPoint(const Offset(8.143, 2.486),
          radius: const Radius.circular(1), clockwise: false),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(7.034, 7.034)
      ..lineTo(5.539, 8.633)
      ..arcToPoint(const Offset(5, 10),
          radius: const Radius.circular(2), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash pulses across the carton';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 - pulse * 0.09;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
