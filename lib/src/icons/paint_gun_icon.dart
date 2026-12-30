import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PaintGunIcon extends DrawIconBase {
  const PaintGunIcon({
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
      ..moveTo(11, 10)
      ..lineTo(11, 9.828)
      ..arcToPoint(const Offset(11.586, 8.414),
          radius: const Radius.circular(2))
      ..lineTo(12.414, 7.586)
      ..arcToPoint(const Offset(13, 6.172),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(13, 3)
      ..arcToPoint(const Offset(12, 2),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6, 2)
      ..arcToPoint(const Offset(5, 3),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(5, 6.172)
      ..arcToPoint(const Offset(5.586, 7.586),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6.414, 8.414)
      ..arcToPoint(const Offset(7, 9.828), radius: const Radius.circular(2))
      ..lineTo(7, 10),
    Path()
      ..moveTo(12, 14)
      ..lineTo(11.19, 17.242)
      ..arcToPoint(const Offset(10.22, 18), radius: const Radius.circular(1))
      ..lineTo(7, 18),
    Path()
      ..moveTo(13, 12)
      ..lineTo(14, 12),
    Path()
      ..moveTo(18.01, 10)
      ..lineTo(18.02, 10),
    Path()
      ..moveTo(18.01, 14)
      ..lineTo(18.02, 14),
    Path()
      ..moveTo(22.01, 12)
      ..lineTo(22.02, 12),
    Path()
      ..moveTo(22.01, 16)
      ..lineTo(22.02, 16),
    Path()
      ..moveTo(22.01, 8)
      ..lineTo(22.02, 8),
    Path()
      ..moveTo(4, 14)
      ..lineTo(2.155, 21.379)
      ..arcToPoint(const Offset(2.64, 22),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(5.22, 22)
      ..arcToPoint(const Offset(6.19, 21.242),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(8, 14),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 10, 11, 4), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Paint mist fades';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.85 * pulse));
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
  }
}
