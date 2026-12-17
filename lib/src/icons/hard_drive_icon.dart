import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HardDriveIcon extends DrawIconBase {
  const HardDriveIcon({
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
      ..moveTo(10, 16)
      ..lineTo(10.01, 16),
    Path()
      ..moveTo(2.212, 11.577)
      ..arcToPoint(const Offset(2, 12.473),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 18)
      ..arcToPoint(const Offset(4, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 20)
      ..arcToPoint(const Offset(22, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 12.473)
      ..arcToPoint(const Offset(21.788, 11.577),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18.55, 5.11)
      ..arcToPoint(const Offset(16.76, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7.24, 4)
      ..arcToPoint(const Offset(5.45, 5.11),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(21.946, 12.013)
      ..lineTo(2.054, 12.013),
    Path()
      ..moveTo(6, 16)
      ..lineTo(6.01, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Drive activity light blinks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    final color = paint.color;
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    paint.color = color.withValues(alpha: color.a * (1 - .8 * pulse));
    canvas.drawPath(_paths[0], paint);
    paint.color =
        color.withValues(alpha: color.a * (1 - .8 * pulse * pulse * pulse));
    canvas.drawPath(_paths[3], paint);
  }
}
