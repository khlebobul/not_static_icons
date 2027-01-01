import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShuffleIcon extends DrawIconBase {
  const ShuffleIcon({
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
      ..moveTo(18, 14)
      ..lineTo(22, 18)
      ..lineTo(18, 22),
    Path()
      ..moveTo(18, 2)
      ..lineTo(22, 6)
      ..lineTo(18, 10),
    Path()
      ..moveTo(2, 18)
      ..lineTo(3.973, 18)
      ..arcToPoint(const Offset(7.273, 16.3),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(12.727, 7.7)
      ..arcToPoint(const Offset(16.027, 6), radius: const Radius.circular(4))
      ..lineTo(22, 6),
    Path()
      ..moveTo(2, 6)
      ..lineTo(3.972, 6)
      ..arcToPoint(const Offset(7.572, 8.2), radius: const Radius.circular(4)),
    Path()
      ..moveTo(22, 18)
      ..lineTo(15.959, 18)
      ..arcToPoint(const Offset(12.659, 16.2), radius: const Radius.circular(4))
      ..lineTo(12.3, 15.75),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrows advance';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(22.0, 12.0);
    canvas.scale(1 - 0.16 * pulse, 1);
    canvas.translate(-22.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
