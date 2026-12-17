import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HotAirBalloonIcon extends DrawIconBase {
  const HotAirBalloonIcon({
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
      ..moveTo(11.5, 18)
      ..cubicTo(10, 15, 9, 12, 9, 9)
      ..arcToPoint(const Offset(15, 9), radius: const Radius.elliptical(3, 7))
      ..cubicTo(15, 12, 14, 15, 12.5, 18),
    Path()
      ..moveTo(15, 18)
      ..cubicTo(18, 15, 20, 13, 20, 9)
      ..arcToPoint(const Offset(4, 9),
          radius: const Radius.elliptical(8, 7), clockwise: false)
      ..cubicTo(4, 13, 6, 15, 9, 18),
    Path()
      ..moveTo(15, 18)
      ..lineTo(9, 18)
      ..lineTo(9, 21)
      ..arcToPoint(const Offset(10, 22),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14, 22)
      ..arcToPoint(const Offset(15, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Balloon floats sideways and up';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(1.4 * wave, -.95 * pulse);
    canvas.translate(12, 12);
    canvas.scale(1 - .065 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
