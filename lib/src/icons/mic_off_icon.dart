import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MicOffIcon extends DrawIconBase {
  const MicOffIcon({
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
      ..moveTo(12, 19)
      ..lineTo(12, 22),
    Path()
      ..moveTo(15, 9.34)
      ..lineTo(15, 5)
      ..arcToPoint(const Offset(9.32, 3.67),
          radius: const Radius.circular(3), clockwise: false),
    Path()
      ..moveTo(16.95, 16.95)
      ..arcToPoint(const Offset(5, 12), radius: const Radius.circular(7))
      ..lineTo(5, 10),
    Path()
      ..moveTo(18.89, 13.23)
      ..arcToPoint(const Offset(19, 12),
          radius: const Radius.circular(7), clockwise: false)
      ..lineTo(19, 10),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(9, 9)
      ..lineTo(9, 12)
      ..arcToPoint(const Offset(14.12, 14.12),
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
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
