import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CartonIcon extends DrawIconBase {
  const CartonIcon({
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
      ..moveTo(13, 22)
      ..lineTo(13, 10)
      ..arcToPoint(const Offset(13.539, 8.633),
          radius: const Radius.circular(2))
      ..lineTo(16, 6)
      ..lineTo(8, 6)
      ..lineTo(5.539, 8.633)
      ..arcToPoint(const Offset(5, 10),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 20)
      ..arcToPoint(const Offset(7, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 22)
      ..arcToPoint(const Offset(19, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 10)
      ..arcToPoint(const Offset(18.461, 8.633),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16, 6)
      ..lineTo(16, 3)
      ..arcToPoint(const Offset(15, 2),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9, 2)
      ..arcToPoint(const Offset(8, 3),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(8, 6),
    Path()
      ..moveTo(5, 10)
      ..lineTo(13, 10),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Carton tips forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 21);
    canvas.rotate(pulse * 0.08);
    canvas.translate(-12, -21);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
