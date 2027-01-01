import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquircleIcon extends DrawIconBase {
  const SquircleIcon({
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
      ..moveTo(12, 3)
      ..cubicTo(19.2, 3, 21, 4.8, 21, 12)
      ..cubicTo(21, 19.2, 19.2, 21, 12, 21)
      ..cubicTo(4.8, 21, 3, 19.2, 3, 12)
      ..cubicTo(3, 4.8, 4.8, 3, 12, 3),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Frame contracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.17 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
