import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HandPlatterIcon extends DrawIconBase {
  const HandPlatterIcon({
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
      ..lineTo(12, 2),
    Path()
      ..moveTo(15.4, 17.4)
      ..lineTo(18.6, 14.6)
      ..arcToPoint(const Offset(21.4, 17.5),
          radius: const Radius.circular(2), largeArc: true)
      ..lineTo(17.8, 20.8)
      ..cubicTo(17.1, 21.6, 16.1, 22, 15, 22)
      ..lineTo(11, 22)
      ..cubicTo(9.9, 22, 8.9, 21.6, 8.2, 20.8)
      ..lineTo(6.898, 19.336)
      ..arcToPoint(const Offset(6.151, 19),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(5, 19),
    Path()
      ..moveTo(2, 14)
      ..lineTo(14, 14)
      ..arcToPoint(const Offset(14, 18), radius: const Radius.circular(2))
      ..lineTo(12, 18),
    Path()
      ..moveTo(4, 10)
      ..lineTo(20, 10),
    Path()
      ..moveTo(5, 10)
      ..arcToPoint(const Offset(19, 10), radius: const Radius.circular(7)),
    Path()
      ..moveTo(5, 14)
      ..lineTo(5, 20)
      ..arcToPoint(const Offset(4, 21), radius: const Radius.circular(1))
      ..lineTo(2, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Platter settles onto the hand';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(0, 2.5 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
