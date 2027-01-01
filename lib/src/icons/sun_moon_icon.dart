import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SunMoonIcon extends DrawIconBase {
  const SunMoonIcon({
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
      ..moveTo(12, 2)
      ..lineTo(12, 4),
    Path()
      ..moveTo(14.837, 16.385)
      ..arcToPoint(const Offset(7.614, 9.163),
          radius: const Radius.circular(6), largeArc: true)
      ..cubicTo(8.238, 9.016, 8.584, 9.823, 8.329, 10.411)
      ..arcToPoint(const Offset(13.589, 15.67),
          radius: const Radius.circular(4), clockwise: false)
      ..cubicTo(14.178, 15.415, 14.985, 15.76, 14.837, 16.385),
    Path()
      ..moveTo(16, 12)
      ..arcToPoint(const Offset(12, 8),
          radius: const Radius.circular(4), clockwise: false),
    Path()
      ..moveTo(19, 5)
      ..lineTo(17.744, 6.256),
    Path()
      ..moveTo(20, 12)
      ..lineTo(22, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Moon turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(0.58 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
