import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PointerOffIcon extends DrawIconBase {
  const PointerOffIcon({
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
      ..moveTo(10, 4.5)
      ..lineTo(10, 4)
      ..arcToPoint(const Offset(7.59, 2.043),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(13.9, 8.4)
      ..arcToPoint(const Offset(12.64, 7.105),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(21.7, 16.2)
      ..arcToPoint(const Offset(22, 14),
          radius: const Radius.circular(8), clockwise: false)
      ..lineTo(22, 11)
      ..arcToPoint(const Offset(18, 11),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(18, 10)
      ..arcToPoint(const Offset(14.37, 8.842),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(7, 15)
      ..lineTo(5.2, 13.2)
      ..arcToPoint(const Offset(2.41, 16.06),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 19.7)
      ..arcToPoint(const Offset(12, 22),
          radius: const Radius.circular(7.74), clockwise: false)
      ..lineTo(14, 22)
      ..arcToPoint(const Offset(19.657, 19.657),
          radius: const Radius.circular(8), clockwise: false),
    Path()
      ..moveTo(6, 6)
      ..lineTo(6, 14),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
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
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
