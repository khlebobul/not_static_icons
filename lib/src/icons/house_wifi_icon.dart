import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HouseWifiIcon extends DrawIconBase {
  const HouseWifiIcon({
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
      ..moveTo(9.5, 13.866)
      ..arcToPoint(const Offset(14.5, 13.876),
          radius: const Radius.circular(4)),
    Path()
      ..moveTo(12, 17)
      ..lineTo(12.01, 17),
    Path()
      ..moveTo(3, 10)
      ..arcToPoint(const Offset(3.709, 8.472), radius: const Radius.circular(2))
      ..lineTo(10.709, 2.472)
      ..arcToPoint(const Offset(13.291, 2.472),
          radius: const Radius.circular(2))
      ..lineTo(20.291, 8.472)
      ..arcToPoint(const Offset(21, 10), radius: const Radius.circular(2))
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(7, 10.754)
      ..arcToPoint(const Offset(17, 10.754), radius: const Radius.circular(8)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Signal ripples up from the dot';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -1 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, -1.7 * pulse);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
