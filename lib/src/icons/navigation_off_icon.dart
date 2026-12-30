import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NavigationOffIcon extends DrawIconBase {
  const NavigationOffIcon({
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
      ..moveTo(11.9, 6.25)
      ..lineTo(19.62, 3.07)
      ..arcToPoint(const Offset(20.92, 4.38), radius: const Radius.circular(1))
      ..lineTo(17.75, 12.09),
    Path()
      ..moveTo(16.1, 16.1)
      ..lineTo(13.93, 21.38)
      ..arcToPoint(const Offset(12.06, 21.34), radius: const Radius.circular(1))
      ..lineTo(10.03, 15.76)
      ..arcToPoint(const Offset(8.23, 13.96),
          radius: const Radius.circular(3), clockwise: false)
      ..lineTo(2.52, 11.88)
      ..arcToPoint(const Offset(2.62, 10.08), radius: const Radius.circular(1))
      ..lineTo(7.9, 7.9),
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
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
