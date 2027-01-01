import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScalingIcon extends DrawIconBase {
  const ScalingIcon({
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
      ..moveTo(12, 3)
      ..lineTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 21)
      ..arcToPoint(const Offset(21, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 12),
    Path()
      ..moveTo(14, 15)
      ..lineTo(9, 15)
      ..lineTo(9, 10),
    Path()
      ..moveTo(16, 3)
      ..lineTo(21, 3)
      ..lineTo(21, 8),
    Path()
      ..moveTo(21, 3)
      ..lineTo(9, 15),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Frame scales down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(3.0, 21.0);
    canvas.scale(1 - 0.2 * pulse);
    canvas.translate(-3.0, -21.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
