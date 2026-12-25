import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LinkOffIcon extends DrawIconBase {
  const LinkOffIcon({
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
      ..moveTo(11.328, 5.672)
      ..lineTo(12.5, 4.5)
      ..arcToPoint(const Offset(20.915, 8.01), radius: const Radius.circular(5))
      ..arcToPoint(const Offset(19.5, 11.5), radius: const Radius.circular(5))
      ..lineTo(18.328, 12.672),
    Path()
      ..moveTo(13, 18)
      ..lineTo(11.5, 19.5)
      ..arcToPoint(const Offset(3.085, 15.99), radius: const Radius.circular(5))
      ..arcToPoint(const Offset(4.5, 12.5), radius: const Radius.circular(5))
      ..lineTo(6, 11),
    Path()
      ..moveTo(14.828, 9.172)
      ..lineTo(15, 9),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(9, 15)
      ..lineTo(12, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Diagonal slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
