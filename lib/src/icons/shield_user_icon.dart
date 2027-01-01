import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShieldUserIcon extends DrawIconBase {
  const ShieldUserIcon({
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
      ..moveTo(20, 13)
      ..cubicTo(20, 18, 16.5, 20.5, 12.34, 21.95)
      ..arcToPoint(const Offset(11.67, 21.94), radius: const Radius.circular(1))
      ..cubicTo(7.5, 20.5, 4, 18, 4, 13)
      ..lineTo(4, 6)
      ..arcToPoint(const Offset(5, 5), radius: const Radius.circular(1))
      ..cubicTo(7, 5, 9.5, 3.8, 11.24, 2.28)
      ..arcToPoint(const Offset(12.76, 2.28),
          radius: const Radius.circular(1.17))
      ..cubicTo(14.51, 3.81, 17, 5, 19, 5)
      ..arcToPoint(const Offset(20, 6), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(6.376, 18.91)
      ..arcToPoint(const Offset(17.625, 18.913),
          radius: const Radius.circular(6)),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 11), radius: 4)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Head lifts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, -pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
