import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BelarusianRubleIcon extends DrawIconBase {
  const BelarusianRubleIcon({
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
      ..moveTo(3, 16)
      ..lineTo(13, 16),
    Path()
      ..moveTo(6, 12)
      ..lineTo(15, 12)
      ..arcToPoint(const Offset(15, 20), radius: const Radius.circular(4))
      ..lineTo(7, 20)
      ..arcToPoint(const Offset(6, 19), radius: const Radius.circular(1))
      ..lineTo(6, 5)
      ..arcToPoint(const Offset(7, 4), radius: const Radius.circular(1))
      ..lineTo(14, 4),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Currency symbol pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 + pulse * 0.12;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
