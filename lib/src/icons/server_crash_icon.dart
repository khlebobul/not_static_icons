import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ServerCrashIcon extends DrawIconBase {
  const ServerCrashIcon({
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
      ..moveTo(6, 10)
      ..lineTo(4, 10)
      ..arcToPoint(const Offset(2, 8), radius: const Radius.circular(2))
      ..lineTo(2, 4)
      ..arcToPoint(const Offset(4, 2), radius: const Radius.circular(2))
      ..lineTo(20, 2)
      ..arcToPoint(const Offset(22, 4), radius: const Radius.circular(2))
      ..lineTo(22, 8)
      ..arcToPoint(const Offset(20, 10), radius: const Radius.circular(2))
      ..lineTo(18, 10),
    Path()
      ..moveTo(6, 14)
      ..lineTo(4, 14)
      ..arcToPoint(const Offset(2, 16),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 20)
      ..arcToPoint(const Offset(4, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 22)
      ..arcToPoint(const Offset(22, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 16)
      ..arcToPoint(const Offset(20, 14),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 14),
    Path()
      ..moveTo(6, 6)
      ..lineTo(6.01, 6),
    Path()
      ..moveTo(6, 18)
      ..lineTo(6.01, 18),
    Path()
      ..moveTo(13, 6)
      ..lineTo(9, 12)
      ..lineTo(15, 12)
      ..lineTo(11, 18),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Fault indicator flashes';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.78 * pulse));
    canvas.drawPath(_paths[4], paint);
  }
}
