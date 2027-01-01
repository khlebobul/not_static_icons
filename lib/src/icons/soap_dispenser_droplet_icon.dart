import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SoapDispenserDropletIcon extends DrawIconBase {
  const SoapDispenserDropletIcon({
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
      ..moveTo(10.5, 2)
      ..lineTo(10.5, 6),
    Path()
      ..moveTo(14, 2)
      ..lineTo(7, 2)
      ..arcToPoint(const Offset(5, 4),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(19.29, 14.76)
      ..arcToPoint(const Offset(17, 11), radius: const Radius.circular(6.67))
      ..arcToPoint(const Offset(14.71, 14.76),
          radius: const Radius.circular(6.6))
      ..cubicTo(13.56, 15.68, 13, 16.8, 13, 17.95)
      ..cubicTo(13, 20.17, 14.8, 22, 17, 22)
      ..cubicTo(19.2, 22, 21, 20.17, 21, 17.95)
      ..cubicTo(21, 16.79, 20.43, 15.69, 19.29, 14.76),
    Path()
      ..moveTo(9.607, 21)
      ..lineTo(6, 21)
      ..arcToPoint(const Offset(4, 19), radius: const Radius.circular(2))
      ..lineTo(4, 12)
      ..arcToPoint(const Offset(6, 10), radius: const Radius.circular(2))
      ..lineTo(13, 10)
      ..lineTo(13, 7)
      ..arcToPoint(const Offset(12, 6),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9, 6)
      ..arcToPoint(const Offset(8, 7),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(8, 10),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Drop retracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(17.0, 11.0);
    canvas.scale(1, 1 - 0.25 * pulse);
    canvas.translate(-17.0, -11.0);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
