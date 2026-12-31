import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RouterIcon extends DrawIconBase {
  const RouterIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 14, 20, 8), const Radius.circular(2))),
    Path()
      ..moveTo(6.01, 18)
      ..lineTo(6, 18),
    Path()
      ..moveTo(10.01, 18)
      ..lineTo(10, 18),
    Path()
      ..moveTo(15, 10)
      ..lineTo(15, 14),
    Path()
      ..moveTo(17.84, 7.17)
      ..arcToPoint(const Offset(12.18, 7.17),
          radius: const Radius.circular(4), clockwise: false),
    Path()
      ..moveTo(20.66, 4.34)
      ..arcToPoint(const Offset(9.35, 4.34),
          radius: const Radius.circular(8), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Wireless signal pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(15, 10);
    canvas.scale(1 - 0.3 * pulse);
    canvas.translate(-15, -10);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
