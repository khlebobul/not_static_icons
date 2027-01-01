import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShrimpIcon extends DrawIconBase {
  const ShrimpIcon({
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
      ..moveTo(10, 2)
      ..arcToPoint(const Offset(13.227, 3.798),
          radius: const Radius.circular(3.28), clockwise: false)
      ..lineTo(19.397, 3.237)
      ..arcToPoint(const Offset(19.614, 8),
          radius: const Radius.circular(1), largeArc: true)
      ..lineTo(8.5, 8)
      ..arcToPoint(const Offset(2.87, 17.75),
          radius: const Radius.circular(6.44), clockwise: false)
      ..arcToPoint(const Offset(8.5, 21),
          radius: const Radius.circular(6.5), clockwise: false)
      ..cubicTo(9.88, 21, 10.5, 20.5, 11, 20),
    Path()
      ..moveTo(10, 8)
      ..arcToPoint(const Offset(10, 16),
          radius: const Radius.circular(8.5), clockwise: false),
    Path()
      ..moveTo(11, 22)
      ..cubicTo(10.5, 21.5, 9.88, 21, 8.5, 21)
      ..arcToPoint(const Offset(8.5, 16), radius: const Radius.circular(1))
      ..lineTo(12, 16)
      ..arcToPoint(const Offset(19, 9),
          radius: const Radius.circular(7), clockwise: false)
      ..lineTo(19, 8),
    Path()
      ..moveTo(13, 12)
      ..lineTo(13.01, 12),
    Path()
      ..moveTo(8, 16)
      ..cubicTo(6, 16, 3.5, 12, 4, 10),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Shrimp curls';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.17 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
