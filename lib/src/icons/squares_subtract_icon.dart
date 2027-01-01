import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquaresSubtractIcon extends DrawIconBase {
  const SquaresSubtractIcon({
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
      ..moveTo(10, 22)
      ..arcToPoint(const Offset(8, 20), radius: const Radius.circular(2)),
    Path()
      ..moveTo(16, 22)
      ..lineTo(14, 22),
    Path()
      ..moveTo(16, 4)
      ..arcToPoint(const Offset(14, 2),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 2)
      ..arcToPoint(const Offset(2, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 14)
      ..arcToPoint(const Offset(4, 16),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7, 16)
      ..arcToPoint(const Offset(8, 15),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(8, 10)
      ..arcToPoint(const Offset(10, 8), radius: const Radius.circular(2))
      ..lineTo(15, 8)
      ..arcToPoint(const Offset(16, 7),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(20, 8)
      ..arcToPoint(const Offset(22, 10), radius: const Radius.circular(2)),
    Path()
      ..moveTo(22, 14)
      ..lineTo(22, 16),
    Path()
      ..moveTo(22, 20)
      ..arcToPoint(const Offset(20, 22), radius: const Radius.circular(2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Removed area fades';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.78 * pulse));
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
  }
}
