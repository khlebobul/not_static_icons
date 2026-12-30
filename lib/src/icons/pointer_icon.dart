import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PointerIcon extends DrawIconBase {
  const PointerIcon({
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
      ..moveTo(22, 14)
      ..arcToPoint(const Offset(14, 22), radius: const Radius.circular(8)),
    Path()
      ..moveTo(18, 11)
      ..lineTo(18, 10)
      ..arcToPoint(const Offset(16, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(14, 10),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(14, 10)
      ..lineTo(14, 9)
      ..arcToPoint(const Offset(12, 7),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(10, 9),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10, 10),
    Path()
      ..moveTo(10, 9.5)
      ..lineTo(10, 4)
      ..arcToPoint(const Offset(8, 2),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(6, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 14),
    Path()
      ..moveTo(18, 11)
      ..arcToPoint(const Offset(22, 11),
          radius: const Radius.circular(2), largeArc: true)
      ..lineTo(22, 14)
      ..arcToPoint(const Offset(14, 22), radius: const Radius.circular(8))
      ..lineTo(12, 22)
      ..cubicTo(9.2, 22, 7.5, 21.14, 6.01, 19.66)
      ..lineTo(2.41, 16.06)
      ..arcToPoint(const Offset(5.24, 13.24), radius: const Radius.circular(2))
      ..lineTo(7, 15),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Finger taps';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 22);
    canvas.scale(1, 1 - 0.15 * pulse);
    canvas.translate(-12, -22);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
