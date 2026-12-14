import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class DoorClosedPackageIcon extends DrawIconBase {
  const DoorClosedPackageIcon({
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
      ..moveTo(18, 13)
      ..lineTo(18, 16),
    Path()
      ..moveTo(19, 9)
      ..lineTo(19, 5)
      ..arcToPoint(const Offset(17, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7, 3)
      ..arcToPoint(const Offset(5, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 21),
    Path()
      ..moveTo(2, 21)
      ..lineTo(10, 21),
    Path()
      ..moveTo(9, 12)
      ..lineTo(9.01, 12),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(14, 13, 8, 8), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Package lifts beside the door';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, -pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
