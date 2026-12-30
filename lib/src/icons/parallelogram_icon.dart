import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ParallelogramIcon extends DrawIconBase {
  const ParallelogramIcon({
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
      ..moveTo(21, 3)
      ..arcToPoint(const Offset(21.95, 4.314), radius: const Radius.circular(1))
      ..lineTo(16.9, 19.627)
      ..arcToPoint(const Offset(15, 21), radius: const Radius.circular(2))
      ..lineTo(3, 21)
      ..arcToPoint(const Offset(2.05, 19.686), radius: const Radius.circular(1))
      ..lineTo(7.1, 4.373)
      ..arcToPoint(const Offset(9, 3), radius: const Radius.circular(2))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sides straighten';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 12);
    canvas.skew(0.2 * pulse, 0);
    canvas.translate(0, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
