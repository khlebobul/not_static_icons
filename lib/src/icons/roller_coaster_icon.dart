import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RollerCoasterIcon extends DrawIconBase {
  const RollerCoasterIcon({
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
      ..moveTo(6, 19)
      ..lineTo(6, 5),
    Path()
      ..moveTo(10, 19)
      ..lineTo(10, 6.8),
    Path()
      ..moveTo(14, 19)
      ..lineTo(14, 11.2),
    Path()
      ..moveTo(18, 5)
      ..lineTo(18, 9),
    Path()
      ..moveTo(18, 19)
      ..lineTo(18, 13),
    Path()
      ..moveTo(22, 19)
      ..lineTo(22, 9),
    Path()
      ..moveTo(2, 19)
      ..lineTo(2, 9)
      ..arcToPoint(const Offset(6, 5), radius: const Radius.circular(4))
      ..cubicTo(8, 5, 10, 6.33, 12, 9)
      ..cubicTo(14, 11.67, 16, 13, 18, 13)
      ..arcToPoint(const Offset(15, 6.35),
          radius: const Radius.circular(4), largeArc: true, clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Track dips';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 19);
    canvas.scale(1, 1 - 0.25 * pulse);
    canvas.translate(-12, -19);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
