import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShieldHouseIcon extends DrawIconBase {
  const ShieldHouseIcon({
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
      ..moveTo(15, 22)
      ..arcToPoint(const Offset(14, 21), radius: const Radius.circular(1))
      ..lineTo(14, 17)
      ..arcToPoint(const Offset(14.445, 16.168),
          radius: const Radius.circular(1))
      ..lineTo(17.445, 14.168)
      ..arcToPoint(const Offset(18.555, 14.168),
          radius: const Radius.circular(1))
      ..lineTo(21.555, 16.168)
      ..arcToPoint(const Offset(22, 17), radius: const Radius.circular(1))
      ..lineTo(22, 21)
      ..arcToPoint(const Offset(21, 22), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(18, 22)
      ..lineTo(18, 19),
    Path()
      ..moveTo(20, 10.418)
      ..lineTo(20, 6)
      ..arcToPoint(const Offset(19, 5),
          radius: const Radius.circular(1), clockwise: false)
      ..cubicTo(17, 5, 14.51, 3.81, 12.76, 2.28)
      ..arcToPoint(const Offset(11.24, 2.28),
          radius: const Radius.circular(1.17), clockwise: false)
      ..cubicTo(9.5, 3.8, 7, 5, 5, 5)
      ..arcToPoint(const Offset(4, 6),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(4, 13)
      ..cubicTo(4, 17.602, 6.67, 20.1, 10.037, 21.603),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'House settles';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(17.0, 22.0);
    canvas.scale(1, 1 - 0.15 * pulse);
    canvas.translate(-17.0, -22.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
