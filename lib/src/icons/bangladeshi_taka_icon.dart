import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BangladeshiTakaIcon extends DrawIconBase {
  const BangladeshiTakaIcon({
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
      ..moveTo(6, 5)
      ..arcToPoint(const Offset(10, 5), radius: const Radius.circular(2))
      ..lineTo(10, 17)
      ..arcToPoint(const Offset(18, 17),
          radius: const Radius.circular(4), clockwise: false)
      ..arcToPoint(const Offset(14, 17),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(6, 9)
      ..lineTo(18, 9),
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
