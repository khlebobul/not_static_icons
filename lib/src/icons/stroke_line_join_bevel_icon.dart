import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StrokeLineJoinBevelIcon extends DrawIconBase {
  const StrokeLineJoinBevelIcon({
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
      ..moveTo(11, 21)
      ..lineTo(11, 18.998),
    Path()
      ..moveTo(3, 3)
      ..lineTo(11.002, 3)
      ..arcToPoint(const Offset(12.706, 3.706),
          radius: const Radius.circular(2.4))
      ..lineTo(20.294, 11.294)
      ..arcToPoint(const Offset(21, 12.998), radius: const Radius.circular(2.4))
      ..lineTo(21, 21),
    Path()
      ..moveTo(5, 13)
      ..lineTo(3, 13),
    Path()
      ..moveTo(9, 13)
      ..lineTo(10, 13)
      ..arcToPoint(const Offset(11, 14), radius: const Radius.circular(1))
      ..lineTo(11, 15),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Join contracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(3.0, 21.0);
    canvas.scale(1 - 0.17 * pulse);
    canvas.translate(-3.0, -21.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
