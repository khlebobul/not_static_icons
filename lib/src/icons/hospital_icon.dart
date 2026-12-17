import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HospitalIcon extends DrawIconBase {
  const HospitalIcon({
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
      ..moveTo(12, 7)
      ..lineTo(12, 11),
    Path()
      ..moveTo(14, 21)
      ..lineTo(14, 18)
      ..arcToPoint(const Offset(10, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10, 21),
    Path()
      ..moveTo(14, 9)
      ..lineTo(10, 9),
    Path()
      ..moveTo(18, 11)
      ..lineTo(20, 11)
      ..arcToPoint(const Offset(22, 13), radius: const Radius.circular(2))
      ..lineTo(22, 19)
      ..arcToPoint(const Offset(20, 21), radius: const Radius.circular(2))
      ..lineTo(4, 21)
      ..arcToPoint(const Offset(2, 19), radius: const Radius.circular(2))
      ..lineTo(2, 10)
      ..arcToPoint(const Offset(4, 8), radius: const Radius.circular(2))
      ..lineTo(6, 8),
    Path()
      ..moveTo(18, 21)
      ..lineTo(18, 5)
      ..arcToPoint(const Offset(16, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 3)
      ..arcToPoint(const Offset(6, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Medical cross expands';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 9);
    canvas.scale(1 + 0.55 * pulse);
    canvas.translate(-12, -9);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
