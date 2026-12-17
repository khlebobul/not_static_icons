import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BigWaveIcon extends DrawIconBase {
  const BigWaveIcon({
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
      ..moveTo(2, 14)
      ..cubicTo(2.6, 14.5, 3.2, 15, 4.5, 15)
      ..cubicTo(5.133, 15, 5.606, 14.872, 6, 14.68),
    Path()
      ..moveTo(2, 20)
      ..cubicTo(2.6, 20.5, 3.2, 21, 4.5, 21)
      ..cubicTo(7, 21, 7, 19, 9.5, 19)
      ..cubicTo(12.1, 19, 11.9, 21, 14.5, 21)
      ..cubicTo(17, 21, 17, 19, 19.5, 19)
      ..cubicTo(20.8, 19, 21.4, 19.5, 22, 20),
    Path()
      ..moveTo(2, 7.383)
      ..cubicTo(4.583, 5.313, 6.397, 3, 10, 3)
      ..cubicTo(11.984, 3, 13.63, 4.083, 13.946, 5.504)
      ..cubicTo(14.006, 5.774, 13.776, 6, 13.5, 6)
      ..arcToPoint(const Offset(13.5, 15),
          radius: const Radius.circular(1), largeArc: true, clockwise: false)
      ..cubicTo(16.5, 15, 16.5, 13, 19.5, 13)
      ..cubicTo(20.8, 13, 21.4, 13.5, 22, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Crest builds above the swell';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 15);
    canvas.scale(1, 1 - .22 * pulse);
    canvas.translate(-12, -15);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, 1.1 * wave);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
