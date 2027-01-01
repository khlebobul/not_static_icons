import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SpaceIcon extends DrawIconBase {
  const SpaceIcon({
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
      ..moveTo(22, 17)
      ..lineTo(22, 18)
      ..cubicTo(22, 18.5, 21.5, 19, 21, 19)
      ..lineTo(3, 19)
      ..cubicTo(2.5, 19, 2, 18.5, 2, 18)
      ..lineTo(2, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Spacebar presses down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 2.0 * pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
