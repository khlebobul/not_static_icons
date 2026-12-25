import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LayoutGridCirclesIcon extends DrawIconBase {
  const LayoutGridCirclesIcon({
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
      ..addOval(Rect.fromCircle(center: const Offset(17.5, 17.5), radius: 3.5)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(17.5, 6.5), radius: 3.5)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(6.5, 17.5), radius: 3.5)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(6.5, 6.5), radius: 3.5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Grid tightens toward the center';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.17 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
