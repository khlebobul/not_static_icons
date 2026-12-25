import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LightbulbIcon extends DrawIconBase {
  const LightbulbIcon({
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
      ..moveTo(15, 14)
      ..cubicTo(15.2, 13, 15.7, 12.3, 16.5, 11.5)
      ..cubicTo(17.5, 10.6, 18, 9.3, 18, 8)
      ..arcToPoint(const Offset(6, 8),
          radius: const Radius.circular(6), clockwise: false)
      ..cubicTo(6, 9, 6.2, 10.2, 7.5, 11.5)
      ..cubicTo(8.2, 12.2, 8.8, 13, 9, 14),
    Path()
      ..moveTo(9, 18)
      ..lineTo(15, 18),
    Path()
      ..moveTo(10, 22)
      ..lineTo(14, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Bulb pulses above the base';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 9);
    canvas.scale(1 + 0.06 * pulse);
    canvas.translate(-12, -9);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
