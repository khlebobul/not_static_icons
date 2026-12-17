import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CamcorderOffIcon extends DrawIconBase {
  const CamcorderOffIcon({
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
      ..moveTo(10, 10)
      ..arcToPoint(const Offset(8, 8),
          radius: const Radius.circular(2), largeArc: true),
    Path()
      ..moveTo(10.002, 4.344)
      ..arcToPoint(const Offset(13.659, 8), radius: const Radius.circular(6))
      ..lineTo(20, 8)
      ..arcToPoint(const Offset(22, 10), radius: const Radius.circular(2))
      ..lineTo(22, 14)
      ..arcToPoint(const Offset(21.233, 15.575),
          radius: const Radius.circular(2)),
    Path()
      ..moveTo(12, 14.472)
      ..lineTo(12, 18)
      ..arcToPoint(const Offset(10, 20), radius: const Radius.circular(2))
      ..lineTo(5.914, 20)
      ..arcToPoint(const Offset(3.914, 18), radius: const Radius.circular(2))
      ..lineTo(3.914, 14.394),
    Path()
      ..moveTo(12, 16)
      ..lineTo(16, 16),
    Path()
      ..moveTo(13.123, 13.123)
      ..arcToPoint(const Offset(4.877, 4.877),
          radius: const Radius.circular(6), largeArc: true),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash draws inward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - .55 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
