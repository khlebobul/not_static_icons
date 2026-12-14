import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BatteryExclamationPointIcon extends DrawIconBase {
  const BatteryExclamationPointIcon({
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
      ..moveTo(10, 8)
      ..lineTo(10, 12),
    Path()
      ..moveTo(14, 6)
      ..lineTo(16, 6)
      ..arcToPoint(const Offset(18, 8), radius: const Radius.circular(2))
      ..lineTo(18, 16)
      ..arcToPoint(const Offset(16, 18), radius: const Radius.circular(2))
      ..lineTo(14, 18),
    Path()
      ..moveTo(22, 14)
      ..lineTo(22, 10),
    Path()
      ..moveTo(6, 18)
      ..lineTo(4, 18)
      ..arcToPoint(const Offset(2, 16), radius: const Radius.circular(2))
      ..lineTo(2, 8)
      ..arcToPoint(const Offset(4, 6), radius: const Radius.circular(2))
      ..lineTo(6, 6),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Battery alert pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(10, 12);
    final scale = 1 + pulse * 0.16;
    canvas.scale(scale);
    canvas.translate(-10, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
