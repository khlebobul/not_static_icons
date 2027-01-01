import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquircleDashedIcon extends DrawIconBase {
  const SquircleDashedIcon({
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
      ..moveTo(13.77, 3.043)
      ..arcToPoint(const Offset(10.23, 3.043),
          radius: const Radius.circular(34), clockwise: false),
    Path()
      ..moveTo(13.771, 20.956)
      ..arcToPoint(const Offset(10.23, 20.957),
          radius: const Radius.circular(33)),
    Path()
      ..moveTo(20.18, 17.74)
      ..cubicTo(19.67, 18.89, 18.89, 19.67, 17.741, 20.18),
    Path()
      ..moveTo(20.18, 6.259)
      ..cubicTo(19.67, 5.111, 18.889, 4.33, 17.74, 3.821),
    Path()
      ..moveTo(20.957, 10.23)
      ..arcToPoint(const Offset(20.957, 13.77),
          radius: const Radius.circular(33)),
    Path()
      ..moveTo(3.043, 10.23)
      ..arcToPoint(const Offset(3.044, 13.771),
          radius: const Radius.circular(34), clockwise: false),
    Path()
      ..moveTo(6.26, 20.179)
      ..cubicTo(5.11, 19.671, 4.33, 18.889, 3.82, 17.741),
    Path()
      ..moveTo(6.26, 3.82)
      ..cubicTo(5.111, 4.33, 4.33, 5.111, 3.82, 6.26),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Dashed frame contracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.15 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
