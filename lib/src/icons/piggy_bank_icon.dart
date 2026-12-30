import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PiggyBankIcon extends DrawIconBase {
  const PiggyBankIcon({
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
      ..moveTo(11, 17)
      ..lineTo(14, 17)
      ..lineTo(14, 19)
      ..arcToPoint(const Offset(15, 20),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(17, 20)
      ..arcToPoint(const Offset(18, 19),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(18, 16)
      ..arcToPoint(const Offset(20, 14),
          radius: const Radius.circular(3.16), clockwise: false)
      ..lineTo(21, 14)
      ..arcToPoint(const Offset(22, 13),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(22, 11)
      ..arcToPoint(const Offset(21, 10),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(20, 10)
      ..arcToPoint(const Offset(18, 6),
          radius: const Radius.circular(5), clockwise: false)
      ..lineTo(18, 3)
      ..arcToPoint(const Offset(14.8, 4.6),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(14.5, 5)
      ..lineTo(11, 5)
      ..arcToPoint(const Offset(5, 11),
          radius: const Radius.circular(6), clockwise: false)
      ..lineTo(5, 12)
      ..arcToPoint(const Offset(7, 16),
          radius: const Radius.circular(5), clockwise: false)
      ..lineTo(7, 19)
      ..arcToPoint(const Offset(8, 20),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(10, 20)
      ..arcToPoint(const Offset(11, 19),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(16, 10)
      ..lineTo(16.01, 10),
    Path()
      ..moveTo(2, 8)
      ..lineTo(2, 9)
      ..arcToPoint(const Offset(4, 11),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 11),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pig blinks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.9 * pulse));
    canvas.drawPath(_paths[1], paint);
  }
}
