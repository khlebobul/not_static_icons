import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BadgeOffIcon extends DrawIconBase {
  const BadgeOffIcon({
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
      ..moveTo(19.074, 19.074)
      ..arcToPoint(const Offset(15.38, 20.15), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(8.63, 20.15), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(3.85, 15.38), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(3.85, 8.62), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(4.926, 4.926),
          radius: const Radius.circular(4)),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(9.008, 3.35)
      ..arcToPoint(const Offset(15.37, 3.85), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(20.15, 8.63), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(20.65, 14.992),
          radius: const Radius.circular(4)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Diagonal slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
