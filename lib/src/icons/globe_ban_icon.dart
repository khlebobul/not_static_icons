import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GlobeBanIcon extends DrawIconBase {
  const GlobeBanIcon({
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
      ..arcToPoint(const Offset(7.992, 12),
          radius: const Radius.circular(14.48))
      ..cubicTo(7.993, 9.136, 9, 5.258, 11, 2.05)
      ..arcToPoint(const Offset(12, 22),
          radius: const Radius.circular(10), clockwise: false),
    Path()
      ..moveTo(15.172, 3.172)
      ..lineTo(20.828, 8.828),
    Path()
      ..moveTo(15.86, 14)
      ..arcToPoint(const Offset(12.001, 22),
          radius: const Radius.circular(14.5))
      ..arcToPoint(const Offset(21.95, 13),
          radius: const Radius.circular(10), clockwise: false),
    Path()
      ..moveTo(2, 12)
      ..lineTo(12.5, 12),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 6), radius: 4)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Ban symbol turns slightly';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(18, 6);
    canvas.rotate(pulse * 0.19);
    canvas.translate(-18, -6);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
