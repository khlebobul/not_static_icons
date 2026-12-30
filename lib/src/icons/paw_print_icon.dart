import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PawPrintIcon extends DrawIconBase {
  const PawPrintIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(11, 4), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 8), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(20, 16), radius: 2)),
    Path()
      ..moveTo(9, 10)
      ..arcToPoint(const Offset(14, 15), radius: const Radius.circular(5))
      ..lineTo(14, 18.5)
      ..arcToPoint(const Offset(7.16, 19.545),
          radius: const Radius.circular(3.5))
      ..quadraticBezierTo(6.52, 17.48, 4.46, 16.84)
      ..arcToPoint(const Offset(5.5, 10), radius: const Radius.circular(3.5))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Toes curl toward the pad';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(10, 14);
    canvas.scale(1 - 0.16 * pulse);
    canvas.translate(-10, -14);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
