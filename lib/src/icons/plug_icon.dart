import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PlugIcon extends DrawIconBase {
  const PlugIcon({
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
      ..lineTo(12, 17),
    Path()
      ..moveTo(15, 8)
      ..lineTo(15, 2),
    Path()
      ..moveTo(17, 8)
      ..arcToPoint(const Offset(18, 9), radius: const Radius.circular(1))
      ..lineTo(18, 13)
      ..arcToPoint(const Offset(14, 17), radius: const Radius.circular(4))
      ..lineTo(10, 17)
      ..arcToPoint(const Offset(6, 13), radius: const Radius.circular(4))
      ..lineTo(6, 9)
      ..arcToPoint(const Offset(7, 8), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(9, 8)
      ..lineTo(9, 2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Prongs retract';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 8);
    canvas.scale(1, 1 - 0.4 * pulse);
    canvas.translate(-12, -8);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
