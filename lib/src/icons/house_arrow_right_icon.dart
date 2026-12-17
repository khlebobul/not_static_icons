import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HouseArrowRightIcon extends DrawIconBase {
  const HouseArrowRightIcon({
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
      ..moveTo(12.353, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 10)
      ..arcToPoint(const Offset(3.709, 8.472), radius: const Radius.circular(2))
      ..lineTo(10.709, 2.472)
      ..arcToPoint(const Offset(13.291, 2.472),
          radius: const Radius.circular(2))
      ..lineTo(20.291, 8.472)
      ..arcToPoint(const Offset(21, 10), radius: const Radius.circular(2))
      ..lineTo(21, 12.344),
    Path()
      ..moveTo(14.87, 12.508)
      ..arcToPoint(const Offset(14, 12),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(10, 12)
      ..arcToPoint(const Offset(9, 13),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9, 21),
    Path()
      ..moveTo(17.999, 21)
      ..lineTo(20.999, 18)
      ..lineTo(14.999, 18),
    Path()
      ..moveTo(20.999, 18)
      ..lineTo(17.999, 15),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow slides right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(1.4 * pulse, 0);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
