import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HoleIcon extends DrawIconBase {
  const HoleIcon({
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
      ..moveTo(2.57, 14)
      ..arcToPoint(const Offset(21.43, 14),
          radius: const Radius.elliptical(10, 6)),
    Path()
      ..addOval(
          Rect.fromCenter(center: const Offset(12, 12), width: 20, height: 12)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Opening narrows to a slit';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1, 1 - .65 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
