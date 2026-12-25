import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LineSquiggleIcon extends DrawIconBase {
  const LineSquiggleIcon({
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
      ..moveTo(7, 3.5)
      ..cubicTo(12, 1.5, 14, 6, 10, 7.5)
      ..cubicTo(1.5, 10, 2, 15, 5, 16)
      ..cubicTo(10, 18, 14, 6, 19, 9)
      ..cubicTo(24, 12, 19.5, 22.5, 15, 21)
      ..cubicTo(10, 18.5, 15.5, 10, 21, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Curve wiggles sideways';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(wave, 0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
