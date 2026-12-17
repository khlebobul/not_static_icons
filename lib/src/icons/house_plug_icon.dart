import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HousePlugIcon extends DrawIconBase {
  const HousePlugIcon({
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
      ..moveTo(10, 12)
      ..lineTo(10, 8.964),
    Path()
      ..moveTo(14, 12)
      ..lineTo(14, 8.964),
    Path()
      ..moveTo(15, 12)
      ..arcToPoint(const Offset(16, 13), radius: const Radius.circular(1))
      ..lineTo(16, 15)
      ..arcToPoint(const Offset(14, 17), radius: const Radius.circular(2))
      ..lineTo(10, 17)
      ..arcToPoint(const Offset(8, 15), radius: const Radius.circular(2))
      ..lineTo(8, 13)
      ..arcToPoint(const Offset(9, 12), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(8.5, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 10)
      ..arcToPoint(const Offset(3.709, 8.472), radius: const Radius.circular(2))
      ..lineTo(10.709, 2.472)
      ..arcToPoint(const Offset(13.291, 2.472),
          radius: const Radius.circular(2))
      ..lineTo(20.291, 8.472)
      ..arcToPoint(const Offset(21, 10), radius: const Radius.circular(2))
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(14, 21)
      ..arcToPoint(const Offset(12, 19), radius: const Radius.circular(2))
      ..lineTo(12, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plug pins retract';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1, 1 - .65 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
