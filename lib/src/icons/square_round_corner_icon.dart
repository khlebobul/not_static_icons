import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareRoundCornerIcon extends DrawIconBase {
  const SquareRoundCornerIcon({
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
      ..moveTo(21, 11)
      ..arcToPoint(const Offset(13, 3),
          radius: const Radius.circular(8), clockwise: false),
    Path()
      ..moveTo(21, 15)
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(9, 3),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Corner fades';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.75 * pulse));
    canvas.drawPath(_paths[0], paint);
  }
}
