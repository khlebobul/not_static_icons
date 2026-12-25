import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HammerBallPeenIcon extends DrawIconBase {
  const HammerBallPeenIcon({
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
      ..moveTo(13, 14)
      ..lineTo(10, 11),
    Path()
      ..moveTo(18, 15)
      ..lineTo(22, 11),
    Path()
      ..moveTo(21.5, 11.5)
      ..lineTo(19.293, 9.293)
      ..arcToPoint(const Offset(19, 8.586), radius: const Radius.circular(1))
      ..lineTo(19, 8)
      ..arcToPoint(const Offset(15, 4),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(14.414, 4)
      ..arcToPoint(const Offset(13.707, 3.707),
          radius: const Radius.circular(1))
      ..lineTo(12.621, 2.621)
      ..arcToPoint(const Offset(9.621, 5.621),
          radius: const Radius.circular(1), largeArc: true, clockwise: false)
      ..lineTo(10.707, 6.707)
      ..arcToPoint(const Offset(11, 7.414), radius: const Radius.circular(1))
      ..lineTo(11, 9.586)
      ..arcToPoint(const Offset(10.707, 10.293),
          radius: const Radius.circular(1))
      ..lineTo(2.621, 18.379)
      ..arcToPoint(const Offset(5.621, 21.381),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14.648, 12.353)
      ..arcToPoint(const Offset(16.352, 12.353),
          radius: const Radius.circular(1.205))
      ..lineTo(18.5, 14.5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hammer swings down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.1 * pulse);
    canvas.rotate(0.19 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
