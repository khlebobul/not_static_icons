import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SplineIcon extends DrawIconBase {
  const SplineIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 5), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(5, 19), radius: 2)),
    Path()
      ..moveTo(5, 17)
      ..arcToPoint(const Offset(17, 5), radius: const Radius.circular(12)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Control points converge';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.25 * pulse, 1);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
