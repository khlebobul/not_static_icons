import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HopIcon extends DrawIconBase {
  const HopIcon({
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
      ..moveTo(10.82, 16.12)
      ..cubicTo(12.51, 16.72, 14.73, 16.91, 16, 16.97)
      ..cubicTo(16.55, 17, 17, 16.55, 16.97, 16)
      ..cubicTo(16.91, 14.73, 16.71, 12.5, 16.12, 10.82),
    Path()
      ..moveTo(11.5, 6.5)
      ..cubicTo(13.14, 6.5, 16.5, 6.12, 18.21, 5.43)
      ..cubicTo(18.73, 5.23, 18.76, 4.61, 18.33, 4.26)
      ..arcToPoint(const Offset(4.26, 18.33),
          radius: const Radius.circular(10), clockwise: false)
      ..cubicTo(4.61, 18.76, 5.22, 18.73, 5.43, 18.21)
      ..cubicTo(6.12, 16.5, 6.5, 13.14, 6.5, 11.5)
      ..cubicTo(7.84, 11.95, 9.6, 12.4, 11.38, 12.12)
      ..arcToPoint(const Offset(12.11, 11.38),
          radius: const Radius.circular(0.88), clockwise: false)
      ..cubicTo(12.41, 9.24, 11.96, 7.88, 11.5, 6.5),
    Path()
      ..moveTo(15.62, 16.95)
      ..cubicTo(15.82, 17.8, 16.24, 19.71, 16.12, 21.23)
      ..arcToPoint(const Offset(15.22, 21.93),
          radius: const Radius.circular(0.77))
      ..arcToPoint(const Offset(11.14, 20.57),
          radius: const Radius.circular(16.6)),
    Path()
      ..moveTo(16.13, 21.05)
      ..cubicTo(17.78, 21.68, 19.81, 21.89, 21, 21.96)
      ..arcToPoint(const Offset(21.96, 21),
          radius: const Radius.circular(0.9), clockwise: false)
      ..arcToPoint(const Offset(21.06, 16.13),
          radius: const Radius.circular(17.7), clockwise: false),
    Path()
      ..moveTo(16.94, 15.62)
      ..cubicTo(17.8, 15.82, 19.71, 16.24, 21.23, 16.12)
      ..arcToPoint(const Offset(21.93, 15.22),
          radius: const Radius.circular(0.77), clockwise: false)
      ..arcToPoint(const Offset(20.57, 11.14),
          radius: const Radius.circular(16.6), clockwise: false),
    Path()
      ..moveTo(17.99, 5.52)
      ..arcToPoint(const Offset(21.14, 10.02),
          radius: const Radius.circular(20.8))
      ..arcToPoint(const Offset(20.46, 11.15),
          radius: const Radius.circular(0.8))
      ..cubicTo(18.13, 11.35, 15.16, 10.83, 12.19, 9.58),
    Path()
      ..moveTo(4.93, 4.93)
      ..lineTo(3, 3)
      ..arcToPoint(const Offset(3, 2), radius: const Radius.circular(0.7)),
    Path()
      ..moveTo(9.58, 12.18)
      ..cubicTo(10.82, 15.16, 11.35, 18.13, 11.15, 20.46)
      ..arcToPoint(const Offset(10.02, 21.14),
          radius: const Radius.circular(0.8))
      ..arcToPoint(const Offset(5.52, 17.99),
          radius: const Radius.circular(20.8)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hop cone sways from the stem';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(4, 4);
    canvas.rotate(.07 * wave);
    canvas.translate(-4, -4);
    canvas.translate(12, 12);
    canvas.scale(1 - .12 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
