import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class IterationCwIcon extends DrawIconBase {
  const IterationCwIcon({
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
      ..moveTo(4, 10)
      ..arcToPoint(const Offset(12, 18),
          radius: const Radius.circular(8), largeArc: true)
      ..lineTo(4, 18),
    Path()
      ..moveTo(8, 22)
      ..lineTo(4, 18)
      ..lineTo(8, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Return arrow swings clockwise';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.2 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
