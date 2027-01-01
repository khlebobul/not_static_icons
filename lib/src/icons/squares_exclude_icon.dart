import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquaresExcludeIcon extends DrawIconBase {
  const SquaresExcludeIcon({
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
      ..moveTo(16, 12)
      ..lineTo(16, 14)
      ..arcToPoint(const Offset(14, 16), radius: const Radius.circular(2))
      ..lineTo(9, 16)
      ..arcToPoint(const Offset(8, 17),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(8, 20)
      ..arcToPoint(const Offset(10, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 22)
      ..arcToPoint(const Offset(22, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 10)
      ..arcToPoint(const Offset(20, 8),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(4, 16)
      ..arcToPoint(const Offset(2, 14), radius: const Radius.circular(2))
      ..lineTo(2, 4)
      ..arcToPoint(const Offset(4, 2), radius: const Radius.circular(2))
      ..lineTo(14, 2)
      ..arcToPoint(const Offset(16, 4), radius: const Radius.circular(2))
      ..lineTo(16, 7)
      ..arcToPoint(const Offset(15, 8), radius: const Radius.circular(1))
      ..lineTo(10, 8)
      ..arcToPoint(const Offset(8, 10),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Overlap fades';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.75 * pulse));
    canvas.drawPath(_paths[0], paint);
  }
}
