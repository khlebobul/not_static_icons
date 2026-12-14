import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CircleLetterAIcon extends DrawIconBase {
  const CircleLetterAIcon({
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
      ..moveTo(15, 14)
      ..lineTo(9, 14),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
    Path()
      ..moveTo(8, 16)
      ..lineTo(11.453, 8.352)
      ..arcToPoint(const Offset(12.547, 8.352),
          radius: const Radius.circular(0.6))
      ..lineTo(16, 16),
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
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
