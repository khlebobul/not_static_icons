import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CircleLetterMIcon extends DrawIconBase {
  const CircleLetterMIcon({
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
      ..moveTo(8, 16.001)
      ..lineTo(8, 8.501)
      ..arcToPoint(const Offset(8.9, 8.201), radius: const Radius.circular(0.5))
      ..lineTo(11.6, 11.8)
      ..arcToPoint(const Offset(12.4, 11.8),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(15.1, 8.2)
      ..arcToPoint(const Offset(16, 8.5), radius: const Radius.circular(0.5))
      ..lineTo(16, 16.001),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter pulses inside the ring';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 + pulse * 0.14;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
