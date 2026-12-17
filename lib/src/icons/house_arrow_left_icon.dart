import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HouseArrowLeftIcon extends DrawIconBase {
  const HouseArrowLeftIcon({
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
      ..moveTo(12.343, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 10)
      ..arcToPoint(const Offset(3.709, 8.473), radius: const Radius.circular(2))
      ..lineTo(10.709, 2.473)
      ..arcToPoint(const Offset(13.291, 2.473),
          radius: const Radius.circular(2))
      ..lineTo(20.291, 8.473)
      ..arcToPoint(const Offset(21, 10.001), radius: const Radius.circular(2))
      ..lineTo(21, 12.355),
    Path()
      ..moveTo(18, 15)
      ..lineTo(15, 18),
    Path()
      ..moveTo(21, 18)
      ..lineTo(15, 18)
      ..lineTo(18, 21),
    Path()
      ..moveTo(9, 21)
      ..lineTo(9, 13)
      ..arcToPoint(const Offset(10, 12.001), radius: const Radius.circular(1))
      ..lineTo(14, 12.001)
      ..arcToPoint(const Offset(14.857, 12.486),
          radius: const Radius.circular(1)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow slides left';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(-2.5 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
