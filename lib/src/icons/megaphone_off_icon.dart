import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MegaphoneOffIcon extends DrawIconBase {
  const MegaphoneOffIcon({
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
      ..moveTo(11.636, 6)
      ..arcToPoint(const Offset(19.4, 3.2),
          radius: const Radius.circular(13), clockwise: false)
      ..arcToPoint(const Offset(21, 4), radius: const Radius.circular(1))
      ..lineTo(21, 15.344),
    Path()
      ..moveTo(14.378, 14.357)
      ..arcToPoint(const Offset(11, 14),
          radius: const Radius.circular(13), clockwise: false)
      ..lineTo(5, 14)
      ..arcToPoint(const Offset(3, 12), radius: const Radius.circular(2))
      ..lineTo(3, 8)
      ..arcToPoint(const Offset(5, 6), radius: const Radius.circular(2))
      ..lineTo(6, 6),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(6, 14)
      ..arcToPoint(const Offset(8.4, 21.2),
          radius: const Radius.circular(12), clockwise: false)
      ..arcToPoint(const Offset(11.6, 18.8),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(10, 14), radius: const Radius.circular(8)),
    Path()
      ..moveTo(8, 8)
      ..lineTo(8, 14),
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
