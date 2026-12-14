import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CircleFadingPlayIcon extends DrawIconBase {
  const CircleFadingPlayIcon({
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
      ..moveTo(12, 2)
      ..arcToPoint(const Offset(19.38, 18.75),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(9, 9.003)
      ..arcToPoint(const Offset(10.517, 8.144),
          radius: const Radius.circular(1))
      ..lineTo(15.514, 11.141)
      ..arcToPoint(const Offset(15.514, 12.859),
          radius: const Radius.circular(1))
      ..lineTo(10.517, 15.856)
      ..arcToPoint(const Offset(9, 14.996), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(2.5, 8.875)
      ..arcToPoint(const Offset(2, 11.875),
          radius: const Radius.circular(10), clockwise: false),
    Path()
      ..moveTo(2.83, 16)
      ..arcToPoint(const Offset(5.26, 19.4),
          radius: const Radius.circular(10), clockwise: false),
    Path()
      ..moveTo(4.636, 5.235)
      ..arcToPoint(const Offset(5.527, 4.378),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(8.644, 21.42)
      ..arcToPoint(const Offset(16.275, 21.04),
          radius: const Radius.circular(10), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Play symbol pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 + pulse * 0.2;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
