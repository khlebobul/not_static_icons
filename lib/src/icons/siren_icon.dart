import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SirenIcon extends DrawIconBase {
  const SirenIcon({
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
      ..moveTo(7, 18)
      ..lineTo(7, 12)
      ..arcToPoint(const Offset(17, 12),
          radius: const Radius.circular(5), largeArc: true)
      ..lineTo(17, 18),
    Path()
      ..moveTo(5, 21)
      ..arcToPoint(const Offset(6, 22),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(18, 22)
      ..arcToPoint(const Offset(19, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(19, 20)
      ..arcToPoint(const Offset(17, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7, 18)
      ..arcToPoint(const Offset(5, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(21, 12)
      ..lineTo(22, 12),
    Path()
      ..moveTo(18.5, 4.5)
      ..lineTo(18, 5),
    Path()
      ..moveTo(2, 12)
      ..lineTo(3, 12),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 3),
    Path()
      ..moveTo(4.929, 4.929)
      ..lineTo(5.636, 5.636),
    Path()
      ..moveTo(12, 12)
      ..lineTo(12, 18),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Warning rays flash';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[7], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.9 * pulse));
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
  }
}
