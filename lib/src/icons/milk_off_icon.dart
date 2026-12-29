import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MilkOffIcon extends DrawIconBase {
  const MilkOffIcon({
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
      ..moveTo(8, 2)
      ..lineTo(16, 2),
    Path()
      ..moveTo(9, 2)
      ..lineTo(9, 3.343)
      ..moveTo(15, 2)
      ..lineTo(15, 4.789)
      ..arcToPoint(const Offset(15.672, 7.008),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(16.328, 7.992)
      ..arcToPoint(const Offset(17, 10.212), radius: const Radius.circular(4))
      ..lineTo(17, 11.343)
      ..moveTo(7.8, 7.8)
      ..lineTo(7.672, 7.992)
      ..arcToPoint(const Offset(7, 10.212),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(7, 20)
      ..arcToPoint(const Offset(9, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(15, 22)
      ..arcToPoint(const Offset(17, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 17),
    Path()
      ..moveTo(7, 15)
      ..arcToPoint(const Offset(12, 15), radius: const Radius.circular(6.47))
      ..arcToPoint(const Offset(15.435, 15.435),
          radius: const Radius.circular(6.47), clockwise: false),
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
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
