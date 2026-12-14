import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GroceriesIcon extends DrawIconBase {
  const GroceriesIcon({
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
      ..moveTo(10, 15)
      ..lineTo(14, 15),
    Path()
      ..moveTo(19.424, 11.095)
      ..arcToPoint(const Offset(19.895, 8.786),
          radius: const Radius.circular(2.5), clockwise: false)
      ..arcToPoint(const Offset(20.319, 5.5),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(18.176, 2.178),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(17.5, 2.68),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(14.213, 3.104),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(11.024, 5.164),
          radius: const Radius.circular(2.5), clockwise: false)
      ..arcToPoint(const Offset(12, 11),
          radius: const Radius.circular(3), clockwise: false)
      ..lineTo(16, 7),
    Path()
      ..moveTo(4, 12.006)
      ..arcToPoint(const Offset(4.994, 11), radius: const Radius.circular(1))
      ..lineTo(19, 11)
      ..arcToPoint(const Offset(20, 12), radius: const Radius.circular(1))
      ..lineTo(20, 19)
      ..arcToPoint(const Offset(18, 21), radius: const Radius.circular(2))
      ..lineTo(6, 21)
      ..arcToPoint(const Offset(4, 19), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(7, 11)
      ..arcToPoint(const Offset(3, 7), radius: const Radius.circular(4))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(4, 4), radius: const Radius.circular(1))
      ..lineTo(6, 4)
      ..arcToPoint(const Offset(9.584, 6.222),
          radius: const Radius.circular(4)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Groceries lift from the basket';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, pulse * -0.45);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
