import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HeartHandshakeIcon extends DrawIconBase {
  const HeartHandshakeIcon({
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
      ..moveTo(19.414, 14.414)
      ..cubicTo(21, 12.828, 22, 11.5, 22, 9.5)
      ..arcToPoint(const Offset(12.409, 5.824),
          radius: const Radius.circular(5.5), clockwise: false)
      ..arcToPoint(const Offset(11.591, 5.825),
          radius: const Radius.circular(0.6))
      ..arcToPoint(const Offset(2, 9.5),
          radius: const Radius.circular(5.5), clockwise: false)
      ..cubicTo(2, 11.8, 3.5, 13.5, 5, 15)
      ..lineTo(10.535, 20.362)
      ..arcToPoint(const Offset(13.414, 20.414),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(13.41, 17.414),
          radius: const Radius.circular(2.12), clockwise: false)
      ..arcToPoint(const Offset(16.41, 14.414),
          radius: const Radius.circular(2.124),
          largeArc: true,
          clockwise: false)
      ..arcToPoint(const Offset(19.414, 14.414),
          radius: const Radius.circular(2.124), clockwise: false)
      ..arcToPoint(const Offset(19.414, 11.586),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17.533, 9.704)
      ..arcToPoint(const Offset(14.124, 9.704),
          radius: const Radius.circular(2.41), clockwise: false)
      ..lineTo(12.414, 11.414)
      ..arcToPoint(const Offset(9.586, 11.414),
          radius: const Radius.circular(2))
      ..arcToPoint(const Offset(9.586, 8.586), radius: const Radius.circular(2))
      ..lineTo(12.409, 5.824),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Joined hands pulse together';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - .12 * pulse);
    canvas.translate(-12, -12);
    canvas.translate(0, 1.1 * wave);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
