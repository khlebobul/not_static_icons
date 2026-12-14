import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BallWaveIcon extends DrawIconBase {
  const BallWaveIcon({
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
      ..moveTo(2, 20)
      ..cubicTo(2.6, 20.5, 3.2, 21, 4.5, 21)
      ..cubicTo(7, 21, 7, 19, 9.5, 19)
      ..cubicTo(12.1, 19, 11.9, 21, 14.5, 21)
      ..cubicTo(17, 21, 17, 19, 19.5, 19)
      ..cubicTo(20.8, 19, 21.4, 19.5, 22, 20),
    Path()
      ..moveTo(7.757, 13.243)
      ..arcToPoint(const Offset(16.243, 4.757),
          radius: const Radius.elliptical(2, 6),
          rotation: 45,
          largeArc: true,
          clockwise: false)
      ..arcToPoint(const Offset(7.757, 13.243),
          radius: const Radius.elliptical(2, 6),
          rotation: 45,
          largeArc: true,
          clockwise: false),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 9), radius: 6)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Ball rolls above the wave';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12, 9);
    canvas.rotate(pulse * 0.5);
    canvas.translate(-12, -9);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
