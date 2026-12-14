import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CircleLetterSIcon extends DrawIconBase {
  const CircleLetterSIcon({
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
      ..moveTo(14.5, 8)
      ..lineTo(11, 8)
      ..arcToPoint(const Offset(11, 12),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(13, 12)
      ..arcToPoint(const Offset(13, 16),
          radius: const Radius.circular(2), largeArc: true)
      ..lineTo(9, 16),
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
