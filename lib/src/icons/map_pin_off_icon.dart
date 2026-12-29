import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MapPinOffIcon extends DrawIconBase {
  const MapPinOffIcon({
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
      ..moveTo(12.75, 7.09)
      ..arcToPoint(const Offset(14.91, 9.25), radius: const Radius.circular(3)),
    Path()
      ..moveTo(17.072, 17.072)
      ..cubicTo(15.438, 19.242, 13.545, 20.984, 12.601, 21.799)
      ..arcToPoint(const Offset(11.399, 21.799),
          radius: const Radius.circular(1))
      ..cubicTo(9.539, 20.193, 4, 14.993, 4, 10)
      ..arcToPoint(const Offset(5.432, 5.432),
          radius: const Radius.circular(8)),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(8.475, 2.818)
      ..arcToPoint(const Offset(20, 10), radius: const Radius.circular(8))
      ..cubicTo(20, 11.183, 19.69, 12.377, 19.19, 13.533),
    Path()
      ..moveTo(9.13, 9.13)
      ..arcToPoint(const Offset(12.87, 12.87),
          radius: const Radius.circular(3), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
