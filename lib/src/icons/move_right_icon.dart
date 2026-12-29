import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MoveRightIcon extends DrawIconBase {
  const MoveRightIcon({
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
      ..moveTo(18, 8)
      ..lineTo(22, 12)
      ..lineTo(18, 16),
    Path()
      ..moveTo(2, 12)
      ..lineTo(22, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow pulls back and points right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(2, 0);
    canvas.scale(1 - 0.27 * pulse, 1);
    canvas.translate(-2, 0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
