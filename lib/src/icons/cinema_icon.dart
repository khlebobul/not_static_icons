import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CinemaIcon extends DrawIconBase {
  const CinemaIcon({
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
      ..moveTo(14, 22)
      ..arcToPoint(const Offset(16, 20), radius: const Radius.circular(2))
      ..lineTo(20, 20)
      ..arcToPoint(const Offset(22, 22), radius: const Radius.circular(2)),
    Path()
      ..moveTo(15.03, 8.44)
      ..arcToPoint(const Offset(15.03, 9.56),
          radius: const Radius.circular(0.65))
      ..lineTo(10.97, 11.91)
      ..arcToPoint(const Offset(10, 11.35), radius: const Radius.circular(0.64))
      ..lineTo(10, 6.65)
      ..arcToPoint(const Offset(10.96, 6.09),
          radius: const Radius.circular(0.647))
      ..close(),
    Path()
      ..moveTo(2, 22)
      ..arcToPoint(const Offset(4, 20), radius: const Radius.circular(2))
      ..lineTo(8, 20)
      ..arcToPoint(const Offset(10, 22), radius: const Radius.circular(2)),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 2, 20, 14), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Play symbol pulses on the screen';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 9);
    final scale = 1 + pulse * 0.2;
    canvas.scale(scale);
    canvas.translate(-12, -9);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
