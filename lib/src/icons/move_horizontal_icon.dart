import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MoveHorizontalIcon extends DrawIconBase {
  const MoveHorizontalIcon({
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
    Path()
      ..moveTo(6, 8)
      ..lineTo(2, 12)
      ..lineTo(6, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrows slide toward each other';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 0);
    canvas.scale(1 - 0.26 * pulse, 1);
    canvas.translate(-12, 0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
