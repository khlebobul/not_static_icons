import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SpeechIcon extends DrawIconBase {
  const SpeechIcon({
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
      ..moveTo(8.8, 20)
      ..lineTo(8.8, 15.9)
      ..lineTo(10.7, 16.1)
      ..arcToPoint(const Offset(12.864, 14),
          radius: const Radius.circular(2.3), clockwise: false)
      ..lineTo(12.864, 8.3)
      ..arcToPoint(const Offset(2, 8.25),
          radius: const Radius.circular(5.37), clockwise: false)
      ..cubicTo(2, 11.05, 2.656, 11.304, 3, 12.8)
      ..arcToPoint(const Offset(3.029, 15.558),
          radius: const Radius.circular(5.8))
      ..lineTo(2, 20),
    Path()
      ..moveTo(19.8, 17.8)
      ..arcToPoint(const Offset(19.803, 7.197),
          radius: const Radius.circular(7.5), clockwise: false),
    Path()
      ..moveTo(17, 15)
      ..arcToPoint(const Offset(16.975, 10.025),
          radius: const Radius.circular(3.5), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sound fades';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.8 * pulse));
    canvas.drawPath(_paths[1], paint);
  }
}
