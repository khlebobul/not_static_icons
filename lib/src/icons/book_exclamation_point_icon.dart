import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BookExclamationPointIcon extends DrawIconBase {
  const BookExclamationPointIcon({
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
      ..moveTo(12, 13)
      ..lineTo(12.01, 13),
    Path()
      ..moveTo(12, 6)
      ..lineTo(12, 9),
    Path()
      ..moveTo(4, 19.5)
      ..lineTo(4, 4.5)
      ..arcToPoint(const Offset(6.5, 2), radius: const Radius.circular(2.5))
      ..lineTo(19, 2)
      ..arcToPoint(const Offset(20, 3), radius: const Radius.circular(1))
      ..lineTo(20, 21)
      ..arcToPoint(const Offset(19, 22), radius: const Radius.circular(1))
      ..lineTo(6.5, 22)
      ..arcToPoint(const Offset(6.5, 17), radius: const Radius.circular(1))
      ..lineTo(20, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Book alert pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 9.5);
    final scale = 1 + pulse * 0.16;
    canvas.scale(scale);
    canvas.translate(-12, -9.5);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
