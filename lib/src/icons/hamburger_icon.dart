import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HamburgerIcon extends DrawIconBase {
  const HamburgerIcon({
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
      ..moveTo(12, 16)
      ..lineTo(4, 16)
      ..arcToPoint(const Offset(4, 12),
          radius: const Radius.circular(2), largeArc: true)
      ..lineTo(20, 12)
      ..arcToPoint(const Offset(20, 16),
          radius: const Radius.circular(2), largeArc: true)
      ..lineTo(15.75, 16),
    Path()
      ..moveTo(5, 12)
      ..arcToPoint(const Offset(3, 10), radius: const Radius.circular(2))
      ..arcToPoint(const Offset(21, 10), radius: const Radius.elliptical(9, 7))
      ..arcToPoint(const Offset(19, 12), radius: const Radius.circular(2)),
    Path()
      ..moveTo(5, 16)
      ..arcToPoint(const Offset(3, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(6, 21),
          radius: const Radius.circular(3), clockwise: false)
      ..lineTo(18, 21)
      ..arcToPoint(const Offset(21, 18),
          radius: const Radius.circular(3), clockwise: false)
      ..arcToPoint(const Offset(19, 16),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(6.67, 12)
      ..lineTo(12.8, 16.6)
      ..arcToPoint(const Offset(15.6, 16.2),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18.75, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Buns squeeze together';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1, 1 - .24 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(12, 16);
    canvas.scale(1, 1 - .3 * pulse);
    canvas.translate(-12, -16);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
