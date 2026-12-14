import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GuitarElectricIcon extends DrawIconBase {
  const GuitarElectricIcon({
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
      ..moveTo(12.172, 11.828)
      ..lineTo(16.414, 7.586),
    Path()
      ..moveTo(16.414, 7.586)
      ..arcToPoint(const Offset(17, 6.172),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 5)
      ..arcToPoint(const Offset(18.177, 3.177),
          radius: const Radius.circular(2))
      ..lineTo(20.59, 2.09)
      ..arcToPoint(const Offset(21.91, 3.41), radius: const Radius.circular(1))
      ..lineTo(20.822, 5.822)
      ..arcToPoint(const Offset(19, 7), radius: const Radius.circular(2))
      ..lineTo(18, 7)
      ..arcToPoint(const Offset(16.414, 7.586),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(6, 16)
      ..lineTo(8, 18),
    Path()
      ..moveTo(8.23, 9.85)
      ..arcToPoint(const Offset(9.51, 8.396), radius: const Radius.circular(3))
      ..arcToPoint(const Offset(11.006, 9.211),
          radius: const Radius.circular(1))
      ..arcToPoint(const Offset(14.789, 12.994),
          radius: const Radius.circular(4), clockwise: false)
      ..arcToPoint(const Offset(15.604, 14.49),
          radius: const Radius.circular(1))
      ..arcToPoint(const Offset(14.15, 15.77), radius: const Radius.circular(3))
      ..lineTo(13.23, 16.15)
      ..arcToPoint(const Offset(12, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(8, 22), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(2, 16), radius: const Radius.circular(6))
      ..arcToPoint(const Offset(6, 12), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(7.85, 10.77),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Guitar rocks across the strings';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(8, 16);
    canvas.rotate(pulse * 0.045);
    canvas.translate(-8, -16);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
