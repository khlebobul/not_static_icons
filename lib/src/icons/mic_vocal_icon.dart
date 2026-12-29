import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MicVocalIcon extends DrawIconBase {
  const MicVocalIcon({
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
      ..moveTo(11, 7.601)
      ..lineTo(5.006, 15.791)
      ..arcToPoint(const Offset(5.106, 17.089),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(5.923, 17.907)
      ..arcToPoint(const Offset(7.237, 17.994),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(15.09, 12),
    Path()
      ..moveTo(16.5, 21.174)
      ..cubicTo(15.5, 20.5, 14.372, 20, 13, 20)
      ..cubicTo(10.942, 20, 9.072, 22.356, 7, 22)
      ..cubicTo(4.928, 21.644, 4.225, 18.631, 5.5, 17.5),
    Path()..addOval(Rect.fromCircle(center: const Offset(16, 7), radius: 5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Microphone tilts on its cable';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(5.5, 17.5);
    canvas.scale(1 - .07 * wave.abs());
    canvas.rotate(0.08 * wave);
    canvas.translate(-5.5, -17.5);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
