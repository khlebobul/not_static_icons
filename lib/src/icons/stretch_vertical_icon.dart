import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StretchVerticalIcon extends DrawIconBase {
  const StretchVerticalIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(4, 2, 6, 20), const Radius.circular(2))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(14, 2, 6, 20), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Columns converge';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.25 * pulse, 1);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
