import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LinkBrokenIcon extends DrawIconBase {
  const LinkBrokenIcon({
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
      ..moveTo(11, 6)
      ..lineTo(12.5, 4.5)
      ..arcToPoint(const Offset(20.915, 8.01), radius: const Radius.circular(5))
      ..arcToPoint(const Offset(19.5, 11.5), radius: const Radius.circular(5))
      ..lineTo(18, 13),
    Path()
      ..moveTo(13, 18)
      ..lineTo(11.5, 19.5)
      ..arcToPoint(const Offset(3.085, 15.99), radius: const Radius.circular(5))
      ..arcToPoint(const Offset(4.5, 12.5), radius: const Radius.circular(5))
      ..lineTo(6, 11),
    Path()
      ..moveTo(17, 20)
      ..lineTo(17, 22),
    Path()
      ..moveTo(2, 7)
      ..lineTo(4, 7),
    Path()
      ..moveTo(20, 17)
      ..lineTo(22, 17),
    Path()
      ..moveTo(7, 2)
      ..lineTo(7, 4),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Break marks flash inward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.24 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
