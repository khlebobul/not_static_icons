import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SportShoeIcon extends DrawIconBase {
  const SportShoeIcon({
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
      ..moveTo(15, 10.42)
      ..lineTo(19.8, 5.35),
    Path()
      ..moveTo(19, 18)
      ..lineTo(22, 18),
    Path()
      ..moveTo(9.5, 22)
      ..lineTo(21.414, 9.415)
      ..arcToPoint(const Offset(21.2, 6.4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(15.59, 2.192)
      ..arcToPoint(const Offset(14, 3),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14, 5)
      ..arcToPoint(const Offset(12.606, 6.906),
          radius: const Radius.circular(2))
      ..lineTo(8.677, 8.053)
      ..arcToPoint(const Offset(8, 9),
          radius: const Radius.circular(1), clockwise: false)
      ..cubicTo(7.845, 15.393, 5.918, 18, 4, 18)
      ..arcToPoint(const Offset(4, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Shoe flexes';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 20.0);
    canvas.scale(1, 1 - 0.18 * pulse);
    canvas.translate(-12.0, -20.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
