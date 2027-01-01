import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquarePenIcon extends DrawIconBase {
  const SquarePenIcon({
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
      ..moveTo(12, 3)
      ..lineTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 21)
      ..arcToPoint(const Offset(21, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 12),
    Path()
      ..moveTo(18.375, 2.625)
      ..arcToPoint(const Offset(21.375, 5.625),
          radius: const Radius.circular(1))
      ..lineTo(12.362, 14.639)
      ..arcToPoint(const Offset(11.509, 15.144),
          radius: const Radius.circular(2))
      ..lineTo(8.636, 15.984)
      ..arcToPoint(const Offset(8.016, 15.364),
          radius: const Radius.circular(0.5))
      ..lineTo(8.856, 12.491)
      ..arcToPoint(const Offset(9.362, 11.639),
          radius: const Radius.circular(2))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pen writes';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(-pulse, pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
