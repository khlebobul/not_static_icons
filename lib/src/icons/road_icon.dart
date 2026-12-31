import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LucideRoadIcon extends DrawIconBase {
  const LucideRoadIcon({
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
      ..moveTo(12, 17)
      ..lineTo(12, 21),
    Path()
      ..moveTo(12, 5)
      ..lineTo(12, 3),
    Path()
      ..moveTo(12, 9)
      ..lineTo(12, 12),
    Path()
      ..moveTo(2.077, 18.449)
      ..arcToPoint(const Offset(4, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 21)
      ..arcToPoint(const Offset(21.924, 18.45),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17.924, 4.45)
      ..arcToPoint(const Offset(16, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 3)
      ..arcToPoint(const Offset(6.076, 4.45),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Center stripe moves down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, 2.4 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
