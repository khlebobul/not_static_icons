import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CanSodaIcon extends DrawIconBase {
  const CanSodaIcon({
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
      ..moveTo(17, 22)
      ..lineTo(18.664, 19.504)
      ..arcToPoint(const Offset(19, 18.394),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 5.606)
      ..arcToPoint(const Offset(18.664, 4.496),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 2),
    Path()
      ..moveTo(18, 22)
      ..lineTo(6, 22),
    Path()
      ..moveTo(18, 2)
      ..lineTo(6, 2),
    Path()
      ..moveTo(5, 17)
      ..lineTo(19, 17),
    Path()
      ..moveTo(5, 7)
      ..lineTo(19, 7),
    Path()
      ..moveTo(7, 22)
      ..lineTo(5.336, 19.504)
      ..arcToPoint(const Offset(5, 18.394), radius: const Radius.circular(2))
      ..lineTo(5, 5.606)
      ..arcToPoint(const Offset(5.336, 4.496), radius: const Radius.circular(2))
      ..lineTo(7, 2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Soda can rocks on its rim';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 22);
    canvas.rotate(pulse * 0.065);
    canvas.translate(-12, -22);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
