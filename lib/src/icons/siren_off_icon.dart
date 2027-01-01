import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SirenOffIcon extends DrawIconBase {
  const SirenOffIcon({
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
      ..moveTo(12, 12)
      ..lineTo(12, 18),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 3),
    Path()
      ..moveTo(12.707, 7.05)
      ..arcToPoint(const Offset(16.95, 11.293),
          radius: const Radius.circular(5)),
    Path()
      ..moveTo(17, 17)
      ..lineTo(17, 18)
      ..lineTo(7, 18)
      ..arcToPoint(const Offset(5, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(6, 22),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(18, 22)
      ..arcToPoint(const Offset(19, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(19, 20)
      ..arcToPoint(const Offset(17, 18),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(18.5, 4.5)
      ..lineTo(18, 5),
    Path()
      ..moveTo(2, 12)
      ..lineTo(3, 12),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(21, 12)
      ..lineTo(22, 12),
    Path()
      ..moveTo(7, 18)
      ..lineTo(7, 12)
      ..arcToPoint(const Offset(8.464, 8.464),
          radius: const Radius.circular(5)),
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
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
  }
}
