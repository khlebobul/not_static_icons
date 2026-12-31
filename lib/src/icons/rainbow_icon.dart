import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RainbowIcon extends DrawIconBase {
  const RainbowIcon({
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
      ..moveTo(22, 17)
      ..arcToPoint(const Offset(2, 17),
          radius: const Radius.circular(10), clockwise: false),
    Path()
      ..moveTo(6, 17)
      ..arcToPoint(const Offset(18, 17), radius: const Radius.circular(6)),
    Path()
      ..moveTo(10, 17)
      ..arcToPoint(const Offset(14, 17), radius: const Radius.circular(2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arches rise';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 17);
    canvas.scale(1, 1 + 0.24 * pulse);
    canvas.translate(-12, -17);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
