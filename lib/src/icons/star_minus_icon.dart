import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StarMinusIcon extends DrawIconBase {
  const StarMinusIcon({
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
      ..moveTo(15, 18)
      ..lineTo(21, 18),
    Path()
      ..moveTo(17.688, 14)
      ..arcToPoint(const Offset(18.104, 13.432),
          radius: const Radius.circular(2.1))
      ..lineTo(21.84, 9.794)
      ..arcToPoint(const Offset(21.546, 8.889),
          radius: const Radius.circular(0.53), clockwise: false)
      ..lineTo(16.38, 8.134)
      ..arcToPoint(const Offset(14.785, 6.974),
          radius: const Radius.circular(2.1))
      ..lineTo(12.475, 2.294)
      ..arcToPoint(const Offset(11.525, 2.295),
          radius: const Radius.circular(0.53), clockwise: false)
      ..lineTo(9.216, 6.974)
      ..arcToPoint(const Offset(7.619, 8.134),
          radius: const Radius.circular(2.1))
      ..lineTo(2.454, 8.889)
      ..arcToPoint(const Offset(2.16, 9.795),
          radius: const Radius.circular(0.53), clockwise: false)
      ..lineTo(5.896, 13.432)
      ..arcToPoint(const Offset(6.507, 15.311),
          radius: const Radius.circular(2.1))
      ..lineTo(5.627, 20.45)
      ..arcToPoint(const Offset(6.396, 21.01),
          radius: const Radius.circular(0.53), clockwise: false)
      ..lineTo(11.013, 18.582)
      ..lineTo(11.04, 18.568),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Minus contracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(18.0, 18.0);
    canvas.scale(1 - 0.4 * pulse);
    canvas.translate(-18.0, -18.0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
