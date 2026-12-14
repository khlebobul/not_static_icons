import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CupcakeIcon extends DrawIconBase {
  const CupcakeIcon({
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
      ..moveTo(12, 22)
      ..lineTo(12, 13),
    Path()
      ..moveTo(14, 4)
      ..lineTo(15, 4)
      ..arcToPoint(const Offset(18, 7), radius: const Radius.circular(3))
      ..lineTo(17.996, 7.125)
      ..arcToPoint(const Offset(21, 11), radius: const Radius.circular(4))
      ..lineTo(21, 13),
    Path()
      ..moveTo(15.5, 22)
      ..lineTo(17, 13),
    Path()
      ..moveTo(21, 13)
      ..arcToPoint(const Offset(21.919, 14.394),
          radius: const Radius.circular(1))
      ..lineTo(19.179, 20.788)
      ..arcToPoint(const Offset(17.34, 22), radius: const Radius.circular(2))
      ..lineTo(6.659, 22)
      ..arcToPoint(const Offset(4.821, 20.788),
          radius: const Radius.circular(2))
      ..lineTo(2.081, 14.394)
      ..arcToPoint(const Offset(3, 13), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(3, 13)
      ..lineTo(3, 11)
      ..arcToPoint(const Offset(6.003, 7.125), radius: const Radius.circular(4))
      ..lineTo(6, 7)
      ..arcToPoint(const Offset(9, 4), radius: const Radius.circular(3))
      ..lineTo(10, 4),
    Path()
      ..moveTo(8.5, 22)
      ..lineTo(7, 13),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 4), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cherry bobs above the frosting';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(0, pulse * -0.75);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
  }
}
