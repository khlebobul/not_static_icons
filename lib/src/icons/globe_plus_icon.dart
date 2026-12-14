import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GlobePlusIcon extends DrawIconBase {
  const GlobePlusIcon({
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
      ..moveTo(15.929, 10.563)
      ..arcToPoint(const Offset(12, 22), radius: const Radius.circular(14.5))
      ..arcToPoint(const Offset(12, 2), radius: const Radius.circular(1))
      ..arcToPoint(const Offset(12.68, 2.768),
          radius: const Radius.circular(15)),
    Path()
      ..moveTo(19, 2)
      ..lineTo(19, 8),
    Path()
      ..moveTo(21.92, 10.734)
      ..arcToPoint(const Offset(12, 22), radius: const Radius.circular(10))
      ..arcToPoint(const Offset(12, 2), radius: const Radius.circular(14.5))
      ..arcToPoint(const Offset(13.266, 2.08),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(22, 12)
      ..lineTo(2, 12),
    Path()
      ..moveTo(22, 5)
      ..lineTo(16, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(19, 5);
    final scale = 1 + pulse * 0.14;
    canvas.scale(scale);
    canvas.translate(-19, -5);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
