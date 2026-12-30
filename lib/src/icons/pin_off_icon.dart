import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PinOffIcon extends DrawIconBase {
  const PinOffIcon({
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
      ..moveTo(12, 17)
      ..lineTo(12, 22),
    Path()
      ..moveTo(15, 9.34)
      ..lineTo(15, 7)
      ..arcToPoint(const Offset(16, 6), radius: const Radius.circular(1))
      ..arcToPoint(const Offset(16, 2),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7.89, 2),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(9, 9)
      ..lineTo(9, 10.76)
      ..arcToPoint(const Offset(7.89, 12.55), radius: const Radius.circular(2))
      ..lineTo(6.11, 13.45)
      ..arcToPoint(const Offset(5, 15.24),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 16)
      ..arcToPoint(const Offset(6, 17),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(17, 17),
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
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
