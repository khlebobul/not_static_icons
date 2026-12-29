import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Minimize2Icon extends DrawIconBase {
  const Minimize2Icon({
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
      ..moveTo(14, 10)
      ..lineTo(21, 3),
    Path()
      ..moveTo(20, 10)
      ..lineTo(14, 10)
      ..lineTo(14, 4),
    Path()
      ..moveTo(3, 21)
      ..lineTo(10, 14),
    Path()
      ..moveTo(4, 14)
      ..lineTo(10, 14)
      ..lineTo(10, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Corners draw inward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.32 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
