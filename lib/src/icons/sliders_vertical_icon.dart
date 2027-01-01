import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SlidersVerticalIcon extends DrawIconBase {
  const SlidersVerticalIcon({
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
      ..moveTo(10, 8)
      ..lineTo(14, 8),
    Path()
      ..moveTo(12, 21)
      ..lineTo(12, 12),
    Path()
      ..moveTo(12, 8)
      ..lineTo(12, 3),
    Path()
      ..moveTo(17, 16)
      ..lineTo(21, 16),
    Path()
      ..moveTo(19, 12)
      ..lineTo(19, 3),
    Path()
      ..moveTo(19, 21)
      ..lineTo(19, 16),
    Path()
      ..moveTo(3, 14)
      ..lineTo(7, 14),
    Path()
      ..moveTo(5, 10)
      ..lineTo(5, 3),
    Path()
      ..moveTo(5, 21)
      ..lineTo(5, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sliders compress';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1, 1 - 0.18 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
