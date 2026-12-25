import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class EggCrackIcon extends DrawIconBase {
  const EggCrackIcon({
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
      ..moveTo(12, 2)
      ..lineTo(11.098, 4.707)
      ..arcToPoint(const Offset(11.219, 5.219),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(13.147, 7.146)
      ..arcToPoint(const Offset(13.147, 7.853),
          radius: const Radius.circular(0.5))
      ..lineTo(10.854, 10.146)
      ..arcToPoint(const Offset(10.854, 10.853),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(12, 12),
    Path()
      ..moveTo(12, 2)
      ..cubicTo(8, 2, 4, 8, 4, 14)
      ..arcToPoint(const Offset(20, 14),
          radius: const Radius.circular(8), clockwise: false)
      ..cubicTo(20, 8, 16, 2, 12, 2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Crack spreads down the shell';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 2 + .4 * pulse);
    canvas.scale(1, 1 + .55 * pulse);
    canvas.translate(-12, -2);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
