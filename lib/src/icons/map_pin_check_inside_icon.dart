import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MapPinCheckInsideIcon extends DrawIconBase {
  const MapPinCheckInsideIcon({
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
    Path()
      ..moveTo(9, 10)
      ..lineTo(11, 12)
      ..lineTo(15, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Check mark pops into place';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12, 10);
    canvas.scale(1 + 0.27 * pulse);
    canvas.translate(-12, -10);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
