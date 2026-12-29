import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MapPinIcon extends DrawIconBase {
  const MapPinIcon({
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
      ..moveTo(20, 10)
      ..cubicTo(20, 14.993, 14.461, 20.193, 12.601, 21.799)
      ..arcToPoint(const Offset(11.399, 21.799),
          radius: const Radius.circular(1))
      ..cubicTo(9.539, 20.193, 4, 14.993, 4, 10)
      ..arcToPoint(const Offset(20, 10), radius: const Radius.circular(8)),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 10), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pin dips toward its tip';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 22);
    canvas.scale(1, 1 - 0.17 * pulse);
    canvas.translate(0, -22);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
