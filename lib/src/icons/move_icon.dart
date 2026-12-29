import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MoveIcon extends DrawIconBase {
  const MoveIcon({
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
      ..moveTo(12, 2)
      ..lineTo(12, 22),
    Path()
      ..moveTo(15, 19)
      ..lineTo(12, 22)
      ..lineTo(9, 19),
    Path()
      ..moveTo(19, 9)
      ..lineTo(22, 12)
      ..lineTo(19, 15),
    Path()
      ..moveTo(2, 12)
      ..lineTo(22, 12),
    Path()
      ..moveTo(5, 9)
      ..lineTo(2, 12)
      ..lineTo(5, 15),
    Path()
      ..moveTo(9, 5)
      ..lineTo(12, 2)
      ..lineTo(15, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrows pull toward the center';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.24 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
