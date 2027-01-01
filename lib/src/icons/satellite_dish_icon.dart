import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SatelliteDishIcon extends DrawIconBase {
  const SatelliteDishIcon({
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
      ..moveTo(18, 12)
      ..arcToPoint(const Offset(12, 6),
          radius: const Radius.circular(6), clockwise: false),
    Path()
      ..moveTo(2.824, 10.459)
      ..arcToPoint(const Offset(13.541, 21.176),
          radius: const Radius.circular(8), clockwise: false)
      ..cubicTo(14.099, 20.9, 14.164, 20.164, 13.724, 19.724)
      ..lineTo(4.276, 10.276)
      ..cubicTo(3.836, 9.836, 3.1, 9.901, 2.824, 10.459),
    Path()
      ..moveTo(22, 12)
      ..arcToPoint(const Offset(12, 2),
          radius: const Radius.circular(10), clockwise: false),
    Path()
      ..moveTo(9, 15)
      ..lineTo(13, 11),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Signal waves fade';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.8 * pulse));
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
  }
}
