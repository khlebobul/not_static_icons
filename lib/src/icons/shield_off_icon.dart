import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShieldOffIcon extends DrawIconBase {
  const ShieldOffIcon({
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
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(5, 5)
      ..arcToPoint(const Offset(4, 6),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(4, 13)
      ..cubicTo(4, 18, 7.5, 20.5, 11.67, 21.94)
      ..arcToPoint(const Offset(12.34, 21.95),
          radius: const Radius.circular(1), clockwise: false)
      ..cubicTo(14.69, 21.13, 16.82, 19.98, 18.24, 18.24),
    Path()
      ..moveTo(9.309, 3.652)
      ..arcToPoint(const Offset(11.24, 2.28),
          radius: const Radius.circular(12.3), clockwise: false)
      ..arcToPoint(const Offset(12.76, 2.28),
          radius: const Radius.circular(1.17))
      ..cubicTo(14.51, 3.81, 17, 5, 19, 5)
      ..arcToPoint(const Offset(20, 6), radius: const Radius.circular(1))
      ..lineTo(20, 13)
      ..arcToPoint(const Offset(19.92, 14.264),
          radius: const Radius.circular(10)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
