import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Maximize2Icon extends DrawIconBase {
  const Maximize2Icon({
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
      ..moveTo(15, 3)
      ..lineTo(21, 3)
      ..lineTo(21, 9),
    Path()
      ..moveTo(21, 3)
      ..lineTo(14, 10),
    Path()
      ..moveTo(3, 21)
      ..lineTo(10, 14),
    Path()
      ..moveTo(9, 21)
      ..lineTo(3, 21)
      ..lineTo(3, 15),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Corners spread outward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 + 0.13 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
