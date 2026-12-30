import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PinIcon extends DrawIconBase {
  const PinIcon({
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
      ..moveTo(12, 17)
      ..lineTo(12, 22),
    Path()
      ..moveTo(9, 10.76)
      ..arcToPoint(const Offset(7.89, 12.55), radius: const Radius.circular(2))
      ..lineTo(6.11, 13.45)
      ..arcToPoint(const Offset(5, 15.24),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 16)
      ..arcToPoint(const Offset(6, 17),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(18, 17)
      ..arcToPoint(const Offset(19, 16),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(19, 15.24)
      ..arcToPoint(const Offset(17.89, 13.45),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16.11, 12.55)
      ..arcToPoint(const Offset(15, 10.76), radius: const Radius.circular(2))
      ..lineTo(15, 7)
      ..arcToPoint(const Offset(16, 6), radius: const Radius.circular(1))
      ..arcToPoint(const Offset(16, 2),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 2)
      ..arcToPoint(const Offset(8, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(9, 7), radius: const Radius.circular(1))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pin presses down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 22);
    canvas.scale(1, 1 - 0.13 * pulse);
    canvas.translate(-12, -22);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
