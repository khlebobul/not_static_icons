import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MouseOffIcon extends DrawIconBase {
  const MouseOffIcon({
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
      ..moveTo(12, 6)
      ..lineTo(12, 6.343),
    Path()
      ..moveTo(18.218, 18.218)
      ..arcToPoint(const Offset(5, 15), radius: const Radius.circular(7))
      ..lineTo(5, 9)
      ..arcToPoint(const Offset(5.782, 5.782),
          radius: const Radius.circular(7)),
    Path()
      ..moveTo(19, 13.343)
      ..lineTo(19, 9)
      ..arcToPoint(const Offset(8.56, 2.902),
          radius: const Radius.circular(7), clockwise: false),
    Path()
      ..moveTo(22, 22)
      ..lineTo(2, 2),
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
