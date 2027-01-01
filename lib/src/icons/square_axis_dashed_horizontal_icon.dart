import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareAxisDashedHorizontalIcon extends DrawIconBase {
  const SquareAxisDashedHorizontalIcon({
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
      ..moveTo(10, 12)
      ..lineTo(8, 12),
    Path()
      ..moveTo(16, 12)
      ..lineTo(14, 12),
    Path()
      ..moveTo(21, 16)
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 16),
    Path()
      ..moveTo(21, 8)
      ..lineTo(21, 5)
      ..arcToPoint(const Offset(19, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 8),
    Path()
      ..moveTo(22, 12)
      ..lineTo(20, 12),
    Path()
      ..moveTo(4, 12)
      ..lineTo(2, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Axis blinks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.8 * pulse));
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
  }
}
