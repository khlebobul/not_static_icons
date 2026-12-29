import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MicroscopeIcon extends DrawIconBase {
  const MicroscopeIcon({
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
      ..moveTo(6, 18)
      ..lineTo(14, 18),
    Path()
      ..moveTo(3, 22)
      ..lineTo(21, 22),
    Path()
      ..moveTo(14, 22)
      ..arcToPoint(const Offset(14, 8),
          radius: const Radius.circular(7), largeArc: true, clockwise: false)
      ..lineTo(13, 8),
    Path()
      ..moveTo(9, 14)
      ..lineTo(11, 14),
    Path()
      ..moveTo(9, 12)
      ..arcToPoint(const Offset(7, 10), radius: const Radius.circular(2))
      ..lineTo(7, 6)
      ..lineTo(13, 6)
      ..lineTo(13, 10)
      ..arcToPoint(const Offset(11, 12), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(12, 6)
      ..lineTo(12, 3)
      ..arcToPoint(const Offset(11, 2),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9, 2)
      ..arcToPoint(const Offset(8, 3),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(8, 6),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lens lowers toward the slide';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 1.9 * pulse);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
