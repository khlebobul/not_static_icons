import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShrinkIcon extends DrawIconBase {
  const ShrinkIcon({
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
      ..moveTo(15, 15)
      ..lineTo(21, 21)
      ..moveTo(15, 15)
      ..lineTo(15, 19.8)
      ..moveTo(15, 15)
      ..lineTo(19.8, 15),
    Path()
      ..moveTo(9, 19.8)
      ..lineTo(9, 15)
      ..moveTo(9, 15)
      ..lineTo(4.2, 15)
      ..moveTo(9, 15)
      ..lineTo(3, 21),
    Path()
      ..moveTo(15, 4.2)
      ..lineTo(15, 9)
      ..moveTo(15, 9)
      ..lineTo(19.8, 9)
      ..moveTo(15, 9)
      ..lineTo(21, 3),
    Path()
      ..moveTo(9, 4.2)
      ..lineTo(9, 9)
      ..moveTo(9, 9)
      ..lineTo(4.2, 9)
      ..moveTo(9, 9)
      ..lineTo(3, 3),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrows converge';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.24 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
