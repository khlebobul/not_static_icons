import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ClockExclamationPointIcon extends DrawIconBase {
  const ClockExclamationPointIcon({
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
      ..moveTo(12, 6)
      ..lineTo(12, 12)
      ..lineTo(16, 14),
    Path()
      ..moveTo(20, 12)
      ..lineTo(20, 17),
    Path()
      ..moveTo(20, 21)
      ..lineTo(20.01, 21),
    Path()
      ..moveTo(21.25, 8.2)
      ..arcToPoint(const Offset(16, 21.16),
          radius: const Radius.circular(10), largeArc: true, clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Clock alert pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(20, 16.5);
    final scale = 1 + pulse * 0.14;
    canvas.scale(scale);
    canvas.translate(-20, -16.5);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
