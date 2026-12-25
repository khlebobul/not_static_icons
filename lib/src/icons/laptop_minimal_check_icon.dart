import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LaptopMinimalCheckIcon extends DrawIconBase {
  const LaptopMinimalCheckIcon({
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
      ..moveTo(2, 20)
      ..lineTo(22, 20),
    Path()
      ..moveTo(9, 10)
      ..lineTo(11, 12)
      ..lineTo(15, 8),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 4, 18, 12), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Check mark pops on screen';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 10);
    canvas.scale(1 + 0.35 * pulse);
    canvas.translate(-12, -10);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
