import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SmartphoneIcon extends DrawIconBase {
  const SmartphoneIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(6, 2, 12, 20), const Radius.circular(2))),
    Path()
      ..moveTo(12, 18)
      ..lineTo(12.01, 18),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Indicator blinks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.9 * pulse));
    canvas.drawPath(_paths[1], paint);
  }
}
