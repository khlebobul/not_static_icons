import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ChocolateBarIcon extends DrawIconBase {
  const ChocolateBarIcon({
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
      ..moveTo(12, 2)
      ..lineTo(12, 12),
    Path()
      ..moveTo(17, 12)
      ..lineTo(17, 4.4)
      ..arcToPoint(const Offset(16.6, 4),
          radius: const Radius.circular(0.4), clockwise: false)
      ..arcToPoint(const Offset(15, 2.4), radius: const Radius.circular(1.6))
      ..arcToPoint(const Offset(14.6, 2),
          radius: const Radius.circular(0.4), clockwise: false)
      ..lineTo(9, 2)
      ..arcToPoint(const Offset(7, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7, 12),
    Path()
      ..moveTo(5, 14)
      ..arcToPoint(const Offset(7, 12), radius: const Radius.circular(2))
      ..lineTo(17, 12)
      ..arcToPoint(const Offset(19, 14), radius: const Radius.circular(2))
      ..lineTo(19, 16)
      ..arcToPoint(const Offset(18, 17), radius: const Radius.circular(1))
      ..arcToPoint(const Offset(17.1, 16.797), radius: const Radius.circular(2))
      ..lineTo(15.9, 16.203)
      ..arcToPoint(const Offset(14.1, 16.203),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12.9, 16.797)
      ..arcToPoint(const Offset(11.1, 16.797), radius: const Radius.circular(2))
      ..lineTo(9.9, 16.203)
      ..arcToPoint(const Offset(8.1, 16.203),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6.9, 16.797)
      ..arcToPoint(const Offset(6, 16.995), radius: const Radius.circular(2))
      ..arcToPoint(const Offset(5, 16), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(7, 16.748)
      ..lineTo(7, 20)
      ..arcToPoint(const Offset(9, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(15, 22)
      ..arcToPoint(const Offset(17, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 16.748),
    Path()
      ..moveTo(7, 7)
      ..lineTo(17, 7),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Chocolate bar shifts in the wrapper';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, pulse * -0.45);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
