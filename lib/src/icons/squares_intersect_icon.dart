import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquaresIntersectIcon extends DrawIconBase {
  const SquaresIntersectIcon({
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
      ..moveTo(14, 2)
      ..arcToPoint(const Offset(16, 4), radius: const Radius.circular(2)),
    Path()
      ..moveTo(16, 22)
      ..lineTo(14, 22),
    Path()
      ..moveTo(2, 10)
      ..lineTo(2, 8),
    Path()
      ..moveTo(2, 4)
      ..arcToPoint(const Offset(4, 2), radius: const Radius.circular(2)),
    Path()
      ..moveTo(20, 8)
      ..arcToPoint(const Offset(22, 10), radius: const Radius.circular(2)),
    Path()
      ..moveTo(22, 14)
      ..lineTo(22, 16),
    Path()
      ..moveTo(22, 20)
      ..arcToPoint(const Offset(20, 22), radius: const Radius.circular(2)),
    Path()
      ..moveTo(4, 16)
      ..arcToPoint(const Offset(2, 14), radius: const Radius.circular(2)),
    Path()
      ..moveTo(8, 10)
      ..arcToPoint(const Offset(10, 8), radius: const Radius.circular(2))
      ..lineTo(15, 8)
      ..arcToPoint(const Offset(16, 9), radius: const Radius.circular(1))
      ..lineTo(16, 14)
      ..arcToPoint(const Offset(14, 16), radius: const Radius.circular(2))
      ..lineTo(9, 16)
      ..arcToPoint(const Offset(8, 15), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(8, 2)
      ..lineTo(10, 2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Outer edges fade';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[4], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.74 * pulse));
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
  }
}
