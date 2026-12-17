import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HeartCrackIcon extends DrawIconBase {
  const HeartCrackIcon({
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
      ..moveTo(12.409, 5.824)
      ..cubicTo(11.707, 6.616, 11.259, 7.32, 10.994, 7.99)
      ..lineTo(13.147, 10.146)
      ..arcToPoint(const Offset(13.147, 10.853),
          radius: const Radius.circular(0.5))
      ..lineTo(10.854, 13.146)
      ..arcToPoint(const Offset(10.854, 13.853),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(12, 15),
    Path()
      ..moveTo(13.508, 20.313)
      ..arcToPoint(const Offset(10.508, 20.332),
          radius: const Radius.circular(2))
      ..lineTo(5, 15)
      ..cubicTo(3.5, 13.5, 2, 11.8, 2, 9.5)
      ..arcToPoint(const Offset(11.591, 5.823),
          radius: const Radius.circular(5.5))
      ..arcToPoint(const Offset(12.409, 5.824),
          radius: const Radius.circular(0.6), clockwise: false)
      ..arcToPoint(const Offset(22, 9.5), radius: const Radius.circular(5.5))
      ..cubicTo(22, 11.79, 20.5, 13.5, 19, 15)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Crack spreads down the heart';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 5.824);
    canvas.scale(1, 1 + .38 * pulse);
    canvas.translate(-12, -5.824);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
