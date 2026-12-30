import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PaintbrushVerticalIcon extends DrawIconBase {
  const PaintbrushVerticalIcon({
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
      ..lineTo(10, 4),
    Path()
      ..moveTo(14, 2)
      ..lineTo(14, 6),
    Path()
      ..moveTo(17, 2)
      ..arcToPoint(const Offset(18, 3), radius: const Radius.circular(1))
      ..lineTo(18, 12)
      ..lineTo(6, 12)
      ..lineTo(6, 3)
      ..arcToPoint(const Offset(7, 2), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(6, 12)
      ..arcToPoint(const Offset(5, 13),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(5, 14)
      ..arcToPoint(const Offset(7, 16),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(9, 16)
      ..arcToPoint(const Offset(10, 17), radius: const Radius.circular(1))
      ..lineTo(10, 19.9)
      ..arcToPoint(const Offset(14, 19.9),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(14, 17)
      ..arcToPoint(const Offset(15, 16), radius: const Radius.circular(1))
      ..lineTo(17, 16)
      ..arcToPoint(const Offset(19, 14),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 13)
      ..arcToPoint(const Offset(18, 12),
          radius: const Radius.circular(1), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Brush presses down';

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
