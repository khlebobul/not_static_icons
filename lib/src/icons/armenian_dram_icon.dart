import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ArmenianDramIcon extends DrawIconBase {
  const ArmenianDramIcon({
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
      ..moveTo(11, 10)
      ..lineTo(19, 10),
    Path()
      ..moveTo(11, 14)
      ..lineTo(19, 14),
    Path()
      ..moveTo(17, 20)
      ..lineTo(17, 10)
      ..arcToPoint(const Offset(5, 10),
          radius: const Radius.circular(6), clockwise: false),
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
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
