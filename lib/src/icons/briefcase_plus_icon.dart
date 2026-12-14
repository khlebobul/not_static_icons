import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BriefcasePlusIcon extends DrawIconBase {
  const BriefcasePlusIcon({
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
      ..moveTo(13.354, 20)
      ..lineTo(4, 20)
      ..arcToPoint(const Offset(2, 18), radius: const Radius.circular(2))
      ..lineTo(2, 8)
      ..arcToPoint(const Offset(4, 6), radius: const Radius.circular(2))
      ..lineTo(20, 6)
      ..arcToPoint(const Offset(22, 8), radius: const Radius.circular(2))
      ..lineTo(22, 11.354),
    Path()
      ..moveTo(16, 11.354)
      ..lineTo(16, 4)
      ..arcToPoint(const Offset(14, 2),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10, 2)
      ..arcToPoint(const Offset(8, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 20),
    Path()
      ..moveTo(16, 17)
      ..lineTo(22, 17),
    Path()
      ..moveTo(19, 14)
      ..lineTo(19, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(19, 17);
    final scale = 1 + pulse * 0.14;
    canvas.scale(scale);
    canvas.translate(-19, -17);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
