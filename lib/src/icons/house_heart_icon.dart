import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HouseHeartIcon extends DrawIconBase {
  const HouseHeartIcon({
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
      ..moveTo(8.62, 13.8)
      ..arcToPoint(const Offset(12, 10.836),
          radius: const Radius.circular(2.25), largeArc: true)
      ..arcToPoint(const Offset(15.38, 13.802),
          radius: const Radius.circular(2.25), largeArc: true)
      ..lineTo(12.754, 16.658)
      ..arcToPoint(const Offset(11.247, 16.658),
          radius: const Radius.circular(0.998))
      ..close(),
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
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Heart beats inside the house';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 13);
    canvas.scale(1 + 0.28 * pulse);
    canvas.translate(-12, -13);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
