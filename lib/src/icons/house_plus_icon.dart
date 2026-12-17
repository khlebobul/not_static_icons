import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HousePlusIcon extends DrawIconBase {
  const HousePlusIcon({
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
      ..moveTo(12.35, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 10)
      ..arcToPoint(const Offset(3.71, 8.47), radius: const Radius.circular(2))
      ..lineTo(10.71, 2.47)
      ..arcToPoint(const Offset(13.29, 2.47), radius: const Radius.circular(2))
      ..lineTo(20.29, 8.47)
      ..arcToPoint(const Offset(21, 10), radius: const Radius.circular(2))
      ..lineTo(21, 12.35),
    Path()
      ..moveTo(14.8, 12.4)
      ..arcToPoint(const Offset(14, 12),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(10, 12)
      ..arcToPoint(const Offset(9, 13),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9, 21),
    Path()
      ..moveTo(15, 18)
      ..lineTo(21, 18),
    Path()
      ..moveTo(18, 15)
      ..lineTo(18, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus expands beside the door';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(18, 18);
    canvas.scale(1 + 0.38 * pulse);
    canvas.translate(-18, -18);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
