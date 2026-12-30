import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ParenthesesIcon extends DrawIconBase {
  const ParenthesesIcon({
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
      ..moveTo(8, 21)
      ..cubicTo(8, 21, 4, 18, 4, 12)
      ..cubicTo(4, 6, 8, 3, 8, 3),
    Path()
      ..moveTo(16, 3)
      ..cubicTo(16, 3, 20, 6, 20, 12)
      ..cubicTo(20, 18, 16, 21, 16, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Brackets move together';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.3 * pulse, 1);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
