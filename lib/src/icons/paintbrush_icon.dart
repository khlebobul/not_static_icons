import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PaintbrushIcon extends DrawIconBase {
  const PaintbrushIcon({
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
      ..moveTo(14.622, 17.897)
      ..lineTo(3.942, 14.984),
    Path()
      ..moveTo(18.376, 2.622)
      ..arcToPoint(const Offset(21.378, 5.624),
          radius: const Radius.circular(1), largeArc: true)
      ..lineTo(17.36, 9.643)
      ..arcToPoint(const Offset(17.36, 10.35),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(18.304, 11.294)
      ..arcToPoint(const Offset(18.304, 14.702),
          radius: const Radius.circular(2.41))
      ..lineTo(17.36, 15.646)
      ..arcToPoint(const Offset(16.653, 15.646),
          radius: const Radius.circular(0.5))
      ..lineTo(8.354, 7.348)
      ..arcToPoint(const Offset(8.354, 6.641),
          radius: const Radius.circular(0.5))
      ..lineTo(9.298, 5.697)
      ..arcToPoint(const Offset(12.706, 5.697),
          radius: const Radius.circular(2.41))
      ..lineTo(13.65, 6.641)
      ..arcToPoint(const Offset(14.357, 6.641),
          radius: const Radius.circular(0.5), clockwise: false)
      ..close(),
    Path()
      ..moveTo(9, 8)
      ..cubicTo(7.196, 10.71, 5.03, 11.46, 2.417, 11.948)
      ..arcToPoint(const Offset(2.115, 12.767),
          radius: const Radius.circular(0.507), clockwise: false)
      ..lineTo(9.435, 21.65)
      ..arcToPoint(const Offset(10.62, 21.854),
          radius: const Radius.circular(1), clockwise: false)
      ..cubicTo(12.735, 20.405, 16, 16.792, 16, 15),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Brush sweeps diagonally';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(-0.45 * pulse, 0.45 * pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
