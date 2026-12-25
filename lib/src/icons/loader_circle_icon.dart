import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LoaderCircleIcon extends DrawIconBase {
  const LoaderCircleIcon({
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
      ..moveTo(21, 12)
      ..arcToPoint(const Offset(14.781, 3.44),
          radius: const Radius.circular(9), largeArc: true),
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
