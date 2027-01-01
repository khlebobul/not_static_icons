import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShoppingCartPlusIcon extends DrawIconBase {
  const ShoppingCartPlusIcon({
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
      ..moveTo(16, 5)
      ..lineTo(22, 5),
    Path()
      ..moveTo(19, 2)
      ..lineTo(19, 8),
    Path()
      ..moveTo(2.05, 2.05)
      ..lineTo(3.149, 2.022)
      ..arcToPoint(const Offset(4.157, 2.837), radius: const Radius.circular(1))
      ..lineTo(6.847, 17.184)
      ..arcToPoint(const Offset(7.83, 18),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(18, 18),
    Path()
      ..moveTo(4.564, 5)
      ..lineTo(12, 5),
    Path()
      ..moveTo(6.25, 14)
      ..lineTo(18.962, 14)
      ..arcToPoint(const Offset(20.953, 12.43),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21.125, 11.389),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 20), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(8, 20), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(19.0, 5.0);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-19.0, -5.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
