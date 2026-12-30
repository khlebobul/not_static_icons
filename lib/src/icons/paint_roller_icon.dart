import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PaintRollerIcon extends DrawIconBase {
  const PaintRollerIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 2, 16, 6), const Radius.circular(2))),
    Path()
      ..moveTo(10, 16)
      ..lineTo(10, 14)
      ..arcToPoint(const Offset(12, 12), radius: const Radius.circular(2))
      ..lineTo(20, 12)
      ..arcToPoint(const Offset(22, 10),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 7)
      ..arcToPoint(const Offset(20, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 5),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(8, 16, 4, 6), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Roller moves down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(10, 22);
    canvas.scale(1, 1 - 0.15 * pulse);
    canvas.translate(-10, -22);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
