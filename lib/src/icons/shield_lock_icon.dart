import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShieldLockIcon extends DrawIconBase {
  const ShieldLockIcon({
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
      ..moveTo(20, 9.807)
      ..lineTo(20, 6)
      ..arcToPoint(const Offset(19, 5),
          radius: const Radius.circular(1), clockwise: false)
      ..cubicTo(17, 5, 14.51, 3.81, 12.76, 2.28)
      ..arcToPoint(const Offset(11.24, 2.28),
          radius: const Radius.circular(1.17), clockwise: false)
      ..cubicTo(9.5, 3.8, 7, 5, 5, 5)
      ..arcToPoint(const Offset(4, 6),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(4, 13)
      ..cubicTo(4, 16.88, 6.107, 19.254, 9, 20.796),
    Path()
      ..moveTo(19, 17)
      ..lineTo(19, 15)
      ..arcToPoint(const Offset(15, 15),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(15, 17),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(13, 17, 8, 5), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lock opens';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -1.6 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
