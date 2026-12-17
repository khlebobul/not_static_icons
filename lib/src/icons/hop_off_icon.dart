import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HopOffIcon extends DrawIconBase {
  const HopOffIcon({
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
      ..cubicTo(16.28, 16.98, 16.53, 16.88, 16.7, 16.7),
    Path()
      ..moveTo(11.14, 20.57)
      ..cubicTo(11.66, 20.81, 13.58, 21.69, 15.22, 21.94)
      ..cubicTo(15.68, 22, 16.08, 21.69, 16.12, 21.23)
      ..cubicTo(16.24, 19.71, 15.82, 17.8, 15.62, 16.95),
    Path()
      ..moveTo(16.13, 21.05)
      ..cubicTo(17.78, 21.68, 19.81, 21.89, 21, 21.96)
      ..arcToPoint(const Offset(21.7, 21.7),
          radius: const Radius.circular(0.9), clockwise: false),
    Path()
      ..moveTo(17.99, 5.52)
      ..arcToPoint(const Offset(21.14, 10.02),
          radius: const Radius.circular(20.8))
      ..arcToPoint(const Offset(20.46, 11.15),
          radius: const Radius.circular(0.8))
      ..cubicTo(19.29, 11.25, 17.96, 11.17, 16.56, 10.9),
    Path()
      ..moveTo(20.57, 11.14)
      ..cubicTo(20.81, 11.66, 21.69, 13.58, 21.94, 15.22)
      ..cubicTo(21.98, 15.52, 21.86, 15.81, 21.63, 15.97),
    Path()
      ..moveTo(4.93, 4.93)
      ..arcToPoint(const Offset(4.26, 18.33),
          radius: const Radius.circular(10), clockwise: false)
      ..cubicTo(4.61, 18.76, 5.22, 18.73, 5.43, 18.21)
      ..cubicTo(6.12, 16.5, 6.5, 13.14, 6.5, 11.5)
      ..cubicTo(7.84, 11.95, 9.6, 12.4, 11.38, 12.12)
      ..arcToPoint(const Offset(11.86, 11.88),
          radius: const Radius.circular(0.85), clockwise: false),
    Path()
      ..moveTo(5.52, 17.99)
      ..cubicTo(6.57, 18.94, 8.43, 20.41, 10.02, 21.14)
      ..arcToPoint(const Offset(11.15, 20.46),
          radius: const Radius.circular(0.8), clockwise: false)
      ..cubicTo(11.35, 18.12, 10.82, 15.16, 9.58, 12.18),
    Path()
      ..moveTo(8.35, 2.68)
      ..arcToPoint(const Offset(18.33, 4.26), radius: const Radius.circular(10))
      ..cubicTo(18.76, 4.61, 18.73, 5.22, 18.21, 5.43)
      ..cubicTo(16.71, 6.03, 13.91, 6.41, 12.14, 6.48),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Diagonal slash contracts and returns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - .52 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[8], paint);
    canvas.restore();
  }
}
