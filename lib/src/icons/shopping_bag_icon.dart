import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShoppingBagIcon extends DrawIconBase {
  const ShoppingBagIcon({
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
      ..moveTo(16, 10)
      ..arcToPoint(const Offset(8, 10), radius: const Radius.circular(4)),
    Path()
      ..moveTo(3.103, 6.034)
      ..lineTo(20.897, 6.034),
    Path()
      ..moveTo(3.4, 5.467)
      ..arcToPoint(const Offset(3, 6.667),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 20)
      ..arcToPoint(const Offset(5, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 22)
      ..arcToPoint(const Offset(21, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 6.667)
      ..arcToPoint(const Offset(20.6, 5.467),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18.6, 2.8)
      ..arcToPoint(const Offset(17, 2),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7, 2)
      ..arcToPoint(const Offset(5.4, 2.8),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Handle flexes';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12.0, 10.0);
    canvas.scale(1, 1 - 0.3 * pulse);
    canvas.translate(-12.0, -10.0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
