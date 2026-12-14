import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CircleLetterDIcon extends DrawIconBase {
  const CircleLetterDIcon({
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
      ..moveTo(12, 8)
      ..arcToPoint(const Offset(12, 16), radius: const Radius.circular(4))
      ..lineTo(9.412, 16)
      ..arcToPoint(const Offset(9, 15.588), radius: const Radius.circular(0.41))
      ..lineTo(9, 8.412)
      ..arcToPoint(const Offset(9.412, 8), radius: const Radius.circular(0.41))
      ..close(),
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
