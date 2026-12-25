import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LaptopMinimalIcon extends DrawIconBase {
  const LaptopMinimalIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 4, 18, 12), const Radius.circular(2))),
    Path()
      ..moveTo(2, 20)
      ..lineTo(22, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Screen folds toward the base';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, 16);
    canvas.scale(1, 1 - 0.42 * pulse);
    canvas.translate(0, -16);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
