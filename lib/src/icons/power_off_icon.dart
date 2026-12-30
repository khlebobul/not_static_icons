import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PowerOffIcon extends DrawIconBase {
  const PowerOffIcon({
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
      ..moveTo(18.36, 6.64)
      ..arcToPoint(const Offset(20.77, 15), radius: const Radius.circular(9)),
    Path()
      ..moveTo(6.16, 6.16)
      ..arcToPoint(const Offset(18.84, 18.84),
          radius: const Radius.circular(9), largeArc: true, clockwise: false),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 6),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
