import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CloudExclamationPointIcon extends DrawIconBase {
  const CloudExclamationPointIcon({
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
      ..moveTo(12, 12)
      ..lineTo(12, 16),
    Path()
      ..moveTo(12, 20)
      ..lineTo(12.01, 20),
    Path()
      ..moveTo(8.128, 16.949)
      ..arcToPoint(const Offset(15.71, 8),
          radius: const Radius.circular(7), largeArc: true)
      ..lineTo(17.5, 8)
      ..arcToPoint(const Offset(17.5, 17), radius: const Radius.circular(1))
      ..lineTo(15.858, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cloud alert pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 16);
    final scale = 1 + pulse * 0.14;
    canvas.scale(scale);
    canvas.translate(-12, -16);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
