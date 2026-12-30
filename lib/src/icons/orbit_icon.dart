import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class OrbitIcon extends DrawIconBase {
  const OrbitIcon({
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
      ..moveTo(20.341, 6.484)
      ..arcToPoint(const Offset(10.266, 21.85),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(3.659, 17.516)
      ..arcToPoint(const Offset(13.74, 2.152),
          radius: const Radius.circular(10)),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 3)),
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 5), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(5, 19), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Satellites orbit the center';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.68 * pulse * (1 - pulse));
    canvas.rotate(1.57 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
