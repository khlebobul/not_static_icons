import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RatIcon extends DrawIconBase {
  const RatIcon({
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
      ..moveTo(13, 22)
      ..lineTo(4, 22)
      ..arcToPoint(const Offset(4, 18), radius: const Radius.circular(2))
      ..lineTo(16, 18),
    Path()
      ..moveTo(13.236, 18)
      ..arcToPoint(const Offset(11.036, 13),
          radius: const Radius.circular(3), clockwise: false),
    Path()
      ..moveTo(16, 9)
      ..lineTo(16.01, 9),
    Path()
      ..moveTo(16.82, 3.94)
      ..arcToPoint(const Offset(20.057, 8.808),
          radius: const Radius.circular(3), largeArc: true)
      ..lineTo(21.872, 11.395)
      ..arcToPoint(const Offset(20.372, 13.495),
          radius: const Radius.circular(1.5))
      ..lineTo(17.5, 13.042)
      ..arcToPoint(const Offset(14, 16.042),
          radius: const Radius.circular(3), clockwise: false),
    Path()
      ..moveTo(17, 4.988)
      ..arcToPoint(const Offset(11.8, 7.04),
          radius: const Radius.circular(3), largeArc: true, clockwise: false)
      ..arcToPoint(const Offset(4, 14.015),
          radius: const Radius.circular(7), clockwise: false)
      ..arcToPoint(const Offset(8, 18),
          radius: const Radius.circular(4), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Rat blinks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.95 * pulse));
    canvas.drawPath(_paths[2], paint);
  }
}
