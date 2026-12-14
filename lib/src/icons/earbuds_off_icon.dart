import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class EarbudsOffIcon extends DrawIconBase {
  const EarbudsOffIcon({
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
      ..moveTo(10, 10)
      ..lineTo(10, 19)
      ..arcToPoint(const Offset(6, 19), radius: const Radius.circular(2))
      ..lineTo(6, 11)
      ..arcToPoint(const Offset(2.25, 9.307), radius: const Radius.circular(5))
      ..arcToPoint(const Offset(2, 8.646), radius: const Radius.circular(1))
      ..lineTo(2, 5.354)
      ..arcToPoint(const Offset(2.25, 4.693), radius: const Radius.circular(1))
      ..arcToPoint(const Offset(3.609, 3.609),
          radius: const Radius.circular(5)),
    Path()
      ..moveTo(14, 14)
      ..lineTo(14, 19)
      ..arcToPoint(const Offset(18, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 18),
    Path()
      ..moveTo(18, 12.343)
      ..lineTo(18, 11)
      ..arcToPoint(const Offset(21.75, 9.307),
          radius: const Radius.circular(5), clockwise: false)
      ..arcToPoint(const Offset(22, 8.646),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(22, 5.354)
      ..arcToPoint(const Offset(21.75, 4.693),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(18, 3),
          radius: const Radius.circular(5), clockwise: false)
      ..arcToPoint(const Offset(14, 7),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(14, 8.343),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash pulses over the earbuds';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 - pulse * 0.09;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
