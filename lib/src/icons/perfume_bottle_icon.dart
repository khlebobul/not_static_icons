import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PerfumeBottleIcon extends DrawIconBase {
  const PerfumeBottleIcon({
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
      ..moveTo(5, 22)
      ..lineTo(11.072, 22),
    Path()
      ..moveTo(15, 5)
      ..cubicTo(23, 4, 23.328, 12.676, 20, 14.536),
    Path()
      ..moveTo(15.802, 10.308)
      ..cubicTo(14.776, 9.465, 14, 8.496, 14, 7),
    Path()
      ..moveTo(2, 2)
      ..lineTo(2.01, 2),
    Path()
      ..moveTo(2, 7)
      ..lineTo(2.01, 7),
    Path()
      ..moveTo(5, 4.5)
      ..lineTo(5.01, 4.5),
    Path()
      ..moveTo(8.127, 22)
      ..arcToPoint(const Offset(4, 15), radius: const Radius.circular(8))
      ..arcToPoint(const Offset(4.879, 12.879),
          radius: const Radius.circular(3))
      ..cubicTo(6.879, 10.879, 10, 10, 10, 7),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 18), radius: 4)),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(9, 2, 6, 5), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Perfume mist fades';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.85 * pulse));
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
  }
}
