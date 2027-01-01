import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SolarPanelIcon extends DrawIconBase {
  const SolarPanelIcon({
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
      ..moveTo(11, 2)
      ..lineTo(13, 2),
    Path()
      ..moveTo(14.28, 14)
      ..lineTo(9.72, 22),
    Path()
      ..moveTo(21, 22)
      ..lineTo(19.442, 18)
      ..lineTo(4.558, 18),
    Path()
      ..moveTo(3, 10)
      ..lineTo(3, 12),
    Path()
      ..moveTo(6.245, 15.04)
      ..arcToPoint(const Offset(8, 14), radius: const Radius.circular(2))
      ..lineTo(20, 14)
      ..arcToPoint(const Offset(20.864, 15.505),
          radius: const Radius.circular(1))
      ..lineTo(17.754, 20.962)
      ..arcToPoint(const Offset(16, 22), radius: const Radius.circular(2))
      ..lineTo(4, 22)
      ..arcToPoint(const Offset(3.137, 20.494),
          radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(7, 2)
      ..arcToPoint(const Offset(3, 6), radius: const Radius.circular(4)),
    Path()
      ..moveTo(8.66, 7.66)
      ..lineTo(10.07, 9.07),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sunlight flickers';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.8 * pulse));
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[6], paint);
  }
}
