import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LoaderIcon extends DrawIconBase {
  const LoaderIcon({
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
      ..lineTo(12, 6),
    Path()
      ..moveTo(16.2, 7.8)
      ..lineTo(19.1, 4.9),
    Path()
      ..moveTo(18, 12)
      ..lineTo(22, 12),
    Path()
      ..moveTo(16.2, 16.2)
      ..lineTo(19.1, 19.1),
    Path()
      ..moveTo(12, 18)
      ..lineTo(12, 22),
    Path()
      ..moveTo(4.9, 19.1)
      ..lineTo(7.8, 16.2),
    Path()
      ..moveTo(2, 12)
      ..lineTo(6, 12),
    Path()
      ..moveTo(4.9, 4.9)
      ..lineTo(7.8, 7.8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Spinner completes one clockwise turn';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(animationValue == 1 ? 0 : math.pi * 2 * animationValue);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
