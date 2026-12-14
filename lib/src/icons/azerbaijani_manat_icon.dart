import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class AzerbaijaniManatIcon extends DrawIconBase {
  const AzerbaijaniManatIcon({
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
      ..moveTo(12, 4)
      ..lineTo(12, 20),
    Path()
      ..moveTo(18, 20)
      ..lineTo(18, 12)
      ..arcToPoint(const Offset(6, 12),
          radius: const Radius.circular(6), clockwise: false)
      ..lineTo(6, 20),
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
