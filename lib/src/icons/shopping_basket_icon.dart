import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShoppingBasketIcon extends DrawIconBase {
  const ShoppingBasketIcon({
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
      ..moveTo(15, 11)
      ..lineTo(14, 20),
    Path()
      ..moveTo(19, 11)
      ..lineTo(15, 4),
    Path()
      ..moveTo(2, 11)
      ..lineTo(22, 11),
    Path()
      ..moveTo(3.5, 11)
      ..lineTo(5.1, 18.4)
      ..arcToPoint(const Offset(7.1, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16.9, 20)
      ..arcToPoint(const Offset(18.9, 18.4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20.6, 11),
    Path()
      ..moveTo(4.5, 15.5)
      ..lineTo(19.5, 15.5),
    Path()
      ..moveTo(5, 11)
      ..lineTo(9, 4),
    Path()
      ..moveTo(9, 11)
      ..lineTo(10, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Handles fold';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(12.0, 11.0);
    canvas.scale(1, 1 - 0.3 * pulse);
    canvas.translate(-12.0, -11.0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
