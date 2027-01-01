import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SyringeIcon extends DrawIconBase {
  const SyringeIcon({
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
      ..moveTo(18, 2)
      ..lineTo(22, 6),
    Path()
      ..moveTo(17, 7)
      ..lineTo(20, 4),
    Path()
      ..moveTo(19, 9)
      ..lineTo(8.7, 19.3)
      ..cubicTo(7.7, 20.3, 6.2, 20.3, 5.3, 19.3)
      ..lineTo(4.7, 18.7)
      ..cubicTo(3.7, 17.7, 3.7, 16.2, 4.7, 15.3)
      ..lineTo(15, 5),
    Path()
      ..moveTo(9, 11)
      ..lineTo(13, 15),
    Path()
      ..moveTo(5, 19)
      ..lineTo(2, 22),
    Path()
      ..moveTo(14, 4)
      ..lineTo(20, 10),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plunger presses down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(2.0, 22.0);
    canvas.scale(1 - 0.16 * pulse);
    canvas.translate(-2.0, -22.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
