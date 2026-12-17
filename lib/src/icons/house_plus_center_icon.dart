import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HousePlusCenterIcon extends DrawIconBase {
  const HousePlusCenterIcon({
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
      ..moveTo(3, 10)
      ..arcToPoint(const Offset(3.709, 8.472), radius: const Radius.circular(2))
      ..lineTo(10.709, 2.472)
      ..arcToPoint(const Offset(13.291, 2.472),
          radius: const Radius.circular(2))
      ..lineTo(20.291, 8.472)
      ..arcToPoint(const Offset(21, 10), radius: const Radius.circular(2))
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(12, 10)
      ..lineTo(12, 16),
    Path()
      ..moveTo(9, 13)
      ..lineTo(15, 13),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus grows inside the house';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12, 13);
    canvas.scale(1 + 0.48 * pulse);
    canvas.translate(-12, -13);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
