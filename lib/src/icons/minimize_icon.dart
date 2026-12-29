import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MinimizeIcon extends DrawIconBase {
  const MinimizeIcon({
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
      ..moveTo(8, 3)
      ..lineTo(8, 6)
      ..arcToPoint(const Offset(6, 8), radius: const Radius.circular(2))
      ..lineTo(3, 8),
    Path()
      ..moveTo(21, 8)
      ..lineTo(18, 8)
      ..arcToPoint(const Offset(16, 6), radius: const Radius.circular(2))
      ..lineTo(16, 3),
    Path()
      ..moveTo(3, 16)
      ..lineTo(6, 16)
      ..arcToPoint(const Offset(8, 18), radius: const Radius.circular(2))
      ..lineTo(8, 21),
    Path()
      ..moveTo(16, 21)
      ..lineTo(16, 18)
      ..arcToPoint(const Offset(18, 16), radius: const Radius.circular(2))
      ..lineTo(21, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Corners draw inward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.32 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
