import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CircleLetterGIcon extends DrawIconBase {
  const CircleLetterGIcon({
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
      ..moveTo(12.5, 12)
      ..lineTo(15, 12)
      ..lineTo(15, 14.268)
      ..arcToPoint(const Offset(14.737, 14.918),
          radius: const Radius.circular(0.88))
      ..arcToPoint(const Offset(12, 8),
          radius: const Radius.circular(4), largeArc: true)
      ..lineTo(14.5, 8),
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
