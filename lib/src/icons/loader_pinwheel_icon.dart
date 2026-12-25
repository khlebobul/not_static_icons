import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LoaderPinwheelIcon extends DrawIconBase {
  const LoaderPinwheelIcon({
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
      ..moveTo(17, 3.34)
      ..arcToPoint(const Offset(12, 12),
          radius: const Radius.circular(5), largeArc: true)
      ..arcToPoint(const Offset(7, 20.66),
          radius: const Radius.circular(5), largeArc: true, clockwise: false),
    Path()
      ..moveTo(22, 12)
      ..arcToPoint(const Offset(12, 12), radius: const Radius.circular(5))
      ..arcToPoint(const Offset(2, 12),
          radius: const Radius.circular(5), clockwise: false),
    Path()
      ..moveTo(7, 3.34)
      ..arcToPoint(const Offset(12, 12),
          radius: const Radius.circular(5), largeArc: true)
      ..arcToPoint(const Offset(17, 20.66),
          radius: const Radius.circular(5), largeArc: true, clockwise: false),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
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
