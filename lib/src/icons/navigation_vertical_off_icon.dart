import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NavigationVerticalOffIcon extends DrawIconBase {
  const NavigationVerticalOffIcon({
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
      ..moveTo(10.26, 4.6)
      ..lineTo(11.07, 2.62)
      ..arcToPoint(const Offset(12.93, 2.62), radius: const Radius.circular(1))
      ..lineTo(16.18, 10.52),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(20, 19.97)
      ..arcToPoint(const Offset(18.57, 20.9), radius: const Radius.circular(1))
      ..lineTo(13.29, 18.4)
      ..arcToPoint(const Offset(10.71, 18.4),
          radius: const Radius.circular(3), clockwise: false)
      ..lineTo(5.43, 20.9)
      ..arcToPoint(const Offset(4.07, 19.62), radius: const Radius.circular(1))
      ..lineTo(8.61, 8.61),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
