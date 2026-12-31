import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RefreshCwIcon extends DrawIconBase {
  const RefreshCwIcon({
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
      ..moveTo(3, 12)
      ..arcToPoint(const Offset(12, 3), radius: const Radius.circular(9))
      ..arcToPoint(const Offset(18.74, 5.74),
          radius: const Radius.circular(9.75))
      ..lineTo(21, 8),
    Path()
      ..moveTo(21, 3)
      ..lineTo(21, 8)
      ..lineTo(16, 8),
    Path()
      ..moveTo(21, 12)
      ..arcToPoint(const Offset(12, 21), radius: const Radius.circular(9))
      ..arcToPoint(const Offset(5.26, 18.26),
          radius: const Radius.circular(9.75))
      ..lineTo(3, 16),
    Path()
      ..moveTo(8, 16)
      ..lineTo(3, 16)
      ..lineTo(3, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrows turn clockwise';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 1.04 * pulse * (1 - pulse));
    canvas.rotate(1.57 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
