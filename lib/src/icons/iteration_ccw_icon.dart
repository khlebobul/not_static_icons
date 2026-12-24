import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class IterationCcwIcon extends DrawIconBase {
  const IterationCcwIcon({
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
      ..moveTo(16, 14)
      ..lineTo(20, 18)
      ..lineTo(16, 22),
    Path()
      ..moveTo(20, 10)
      ..arcToPoint(const Offset(12, 18),
          radius: const Radius.circular(8), largeArc: true, clockwise: false)
      ..lineTo(20, 18),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Return arrow swings counterclockwise';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(-0.2 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
