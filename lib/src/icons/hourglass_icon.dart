import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HourglassIcon extends DrawIconBase {
  const HourglassIcon({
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
      ..moveTo(5, 22)
      ..lineTo(19, 22),
    Path()
      ..moveTo(5, 2)
      ..lineTo(19, 2),
    Path()
      ..moveTo(17, 22)
      ..lineTo(17, 17.828)
      ..arcToPoint(const Offset(16.414, 16.414),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12, 12)
      ..lineTo(7.586, 16.414)
      ..arcToPoint(const Offset(7, 17.828),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7, 22),
    Path()
      ..moveTo(7, 2)
      ..lineTo(7, 6.172)
      ..arcToPoint(const Offset(7.586, 7.586),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12, 12)
      ..lineTo(16.414, 7.586)
      ..arcToPoint(const Offset(17, 6.172),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hourglass flips over';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    if (animationValue == 1) {
      drawIconPaths(canvas, paint, _paths);
      return;
    }
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(math.pi * animationValue);
    canvas.translate(-12, -12);
    canvas.translate(12, 12);
    canvas.scale(1 - .14 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
