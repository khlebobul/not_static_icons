import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MoveVerticalIcon extends DrawIconBase {
  const MoveVerticalIcon({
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
      ..moveTo(8, 18)
      ..lineTo(12, 22)
      ..lineTo(16, 18),
    Path()
      ..moveTo(8, 6)
      ..lineTo(12, 2)
      ..lineTo(16, 6),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrows slide toward each other';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 12);
    canvas.scale(1, 1 - 0.26 * pulse);
    canvas.translate(0, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
