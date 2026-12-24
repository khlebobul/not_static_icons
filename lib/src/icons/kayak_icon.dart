import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class KayakIcon extends DrawIconBase {
  const KayakIcon({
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
      ..moveTo(18, 17)
      ..arcToPoint(const Offset(17, 18),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(17, 19)
      ..arcToPoint(const Offset(19, 17),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..close(),
    Path()
      ..moveTo(20.97, 3.61)
      ..arcToPoint(const Offset(20.39, 3.03),
          radius: const Radius.circular(0.45), clockwise: false)
      ..cubicTo(10.2, 6.6, 6.6, 10.2, 3.03, 20.39)
      ..arcToPoint(const Offset(3.61, 20.97),
          radius: const Radius.circular(0.45), clockwise: false)
      ..cubicTo(13.8, 17.4, 17.4, 13.8, 20.97, 3.61),
    Path()
      ..moveTo(6.707, 6.707)
      ..lineTo(17.293, 17.293),
    Path()
      ..moveTo(7, 5)
      ..arcToPoint(const Offset(5, 7),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(6, 7)
      ..arcToPoint(const Offset(7, 6),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Paddle sweeps across the kayak';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.18 * wave);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
