import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CheeseIcon extends DrawIconBase {
  const CheeseIcon({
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
      ..moveTo(14, 11)
      ..arcToPoint(const Offset(8, 11), radius: const Radius.circular(3))
      ..arcToPoint(const Offset(14, 11), radius: const Radius.circular(5)),
    Path()
      ..moveTo(14.292, 2.436)
      ..arcToPoint(const Offset(15.755, 2.348),
          radius: const Radius.circular(1.55))
      ..lineTo(16.033, 2.478)
      ..arcToPoint(const Offset(22, 11), radius: const Radius.circular(10.33))
      ..lineTo(22, 19)
      ..arcToPoint(const Offset(20, 21), radius: const Radius.circular(2))
      ..lineTo(18.25, 21)
      ..arcToPoint(const Offset(17.985, 20.75),
          radius: const Radius.circular(0.28))
      ..arcToPoint(const Offset(14.015, 20.75),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(13.75, 21), radius: const Radius.circular(0.28))
      ..lineTo(4, 21)
      ..arcToPoint(const Offset(2, 19), radius: const Radius.circular(2))
      ..lineTo(2, 18.25)
      ..arcToPoint(const Offset(2.25, 17.985),
          radius: const Radius.circular(0.28))
      ..arcToPoint(const Offset(2.204, 14.01),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(2, 13.796), radius: const Radius.circular(0.21))
      ..lineTo(2, 11.118)
      ..arcToPoint(const Offset(2.952, 9.415), radius: const Radius.circular(2))
      ..lineTo(9.014, 5.683)
      ..arcToPoint(const Offset(9.284, 5.681),
          radius: const Radius.circular(0.3))
      ..arcToPoint(const Offset(13, 3.5),
          radius: const Radius.circular(2.5), clockwise: false)
      ..lineTo(12.998, 3.396)
      ..arcToPoint(const Offset(13.12, 3.156),
          radius: const Radius.circular(0.3))
      ..close(),
    Path()
      ..moveTo(22, 11)
      ..lineTo(14, 11),
    Path()
      ..moveTo(8, 11)
      ..lineTo(2, 11),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cheese wedge rocks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 20);
    canvas.rotate(pulse * 0.065);
    canvas.translate(-12, -20);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
