import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StrokeLineCapButtIcon extends DrawIconBase {
  const StrokeLineCapButtIcon({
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
      ..moveTo(14, 12)
      ..lineTo(16, 12),
    Path()
      ..moveTo(2, 12)
      ..lineTo(4, 12),
    Path()
      ..moveTo(2, 4)
      ..lineTo(20, 4)
      ..arcToPoint(const Offset(22, 6), radius: const Radius.circular(2))
      ..lineTo(22, 18)
      ..arcToPoint(const Offset(20, 20), radius: const Radius.circular(2))
      ..lineTo(2, 20),
    Path()
      ..moveTo(20, 12)
      ..lineTo(22, 12),
    Path()
      ..moveTo(8, 12)
      ..lineTo(10, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Stroke shortens';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(2.0, 12.0);
    canvas.scale(1 - 0.2 * pulse, 1);
    canvas.translate(-2.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
