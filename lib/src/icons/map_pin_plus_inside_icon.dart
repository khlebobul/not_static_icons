import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MapPinPlusInsideIcon extends DrawIconBase {
  const MapPinPlusInsideIcon({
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
      ..moveTo(12, 7)
      ..lineTo(12, 13),
    Path()
      ..moveTo(9, 10)
      ..lineTo(15, 10),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus turns through a quarter turn';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12, 10);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-12, -10);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
