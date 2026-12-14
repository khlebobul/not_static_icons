import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class DoorStairwellIcon extends DrawIconBase {
  const DoorStairwellIcon({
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
      ..moveTo(12, 17)
      ..lineTo(12, 14)
      ..arcToPoint(const Offset(13, 13), radius: const Radius.circular(1))
      ..lineTo(19, 13),
    Path()
      ..moveTo(19, 17)
      ..lineTo(10, 17)
      ..arcToPoint(const Offset(9, 18),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9, 21),
    Path()
      ..moveTo(19, 21)
      ..lineTo(19, 5)
      ..arcToPoint(const Offset(17, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7, 3)
      ..arcToPoint(const Offset(5, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 21),
    Path()
      ..moveTo(19, 9)
      ..lineTo(16, 9)
      ..arcToPoint(const Offset(15, 10),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(15, 13),
    Path()
      ..moveTo(22, 21)
      ..lineTo(2, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Stairway rises inside the doorway';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(0, pulse * -0.75);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
