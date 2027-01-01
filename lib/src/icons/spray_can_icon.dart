import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SprayCanIcon extends DrawIconBase {
  const SprayCanIcon({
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
      ..moveTo(12, 19)
      ..lineTo(20, 16),
    Path()
      ..moveTo(14, 6)
      ..lineTo(12, 6),
    Path()
      ..moveTo(18, 8.172)
      ..lineTo(18, 5)
      ..arcToPoint(const Offset(17, 4),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(15, 4)
      ..arcToPoint(const Offset(14, 5),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14, 8.172),
    Path()
      ..moveTo(20, 11)
      ..lineTo(12, 14),
    Path()
      ..moveTo(20, 20)
      ..arcToPoint(const Offset(18, 22), radius: const Radius.circular(2))
      ..lineTo(14, 22)
      ..arcToPoint(const Offset(12, 20), radius: const Radius.circular(2))
      ..lineTo(12, 11)
      ..arcToPoint(const Offset(15, 8), radius: const Radius.circular(3))
      ..lineTo(17, 8)
      ..arcToPoint(const Offset(20, 11), radius: const Radius.circular(3))
      ..close(),
    Path()
      ..moveTo(4, 10)
      ..lineTo(4.01, 10),
    Path()
      ..moveTo(4, 2)
      ..lineTo(4.01, 2),
    Path()
      ..moveTo(4, 6)
      ..lineTo(4.01, 6),
    Path()
      ..moveTo(8, 4)
      ..lineTo(8.01, 4),
    Path()
      ..moveTo(8, 8)
      ..lineTo(8.01, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Mist fades';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.88 * pulse));
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
  }
}
