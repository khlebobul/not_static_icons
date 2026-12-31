import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RugbyBallIcon extends DrawIconBase {
  const RugbyBallIcon({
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
      ..moveTo(15.34, 2.138)
      ..arcToPoint(const Offset(2.138, 15.34),
          radius: const Radius.circular(15), clockwise: false)
      ..cubicTo(1.781, 18.28, 2.142, 20.259, 2.943, 21.057)
      ..cubicTo(3.741, 21.857, 5.721, 22.219, 8.661, 21.862)
      ..arcToPoint(const Offset(21.862, 8.661),
          radius: const Radius.circular(15), clockwise: false)
      ..cubicTo(22.219, 5.721, 21.858, 3.741, 21.057, 2.943)
      ..cubicTo(20.259, 2.143, 18.279, 1.781, 15.34, 2.138),
    Path()
      ..moveTo(10, 10)
      ..lineTo(14, 14),
    Path()
      ..moveTo(13, 7)
      ..lineTo(17, 11),
    Path()
      ..moveTo(17, 7)
      ..lineTo(7, 17),
    Path()
      ..moveTo(7, 13)
      ..lineTo(11, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Ball spins';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 1.04 * pulse * (1 - pulse));
    canvas.rotate(1.57 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
