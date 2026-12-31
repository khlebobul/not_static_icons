import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RocketIcon extends DrawIconBase {
  const RocketIcon({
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
      ..moveTo(12, 15)
      ..lineTo(12, 20)
      ..cubicTo(12, 20, 15.03, 19.45, 16, 18)
      ..cubicTo(17.08, 16.38, 16, 13, 16, 13),
    Path()
      ..moveTo(4.5, 16.5)
      ..cubicTo(3, 17.76, 2.5, 21.5, 2.5, 21.5)
      ..cubicTo(2.5, 21.5, 6.24, 21, 7.5, 19.5)
      ..cubicTo(8.21, 18.66, 8.2, 17.37, 7.41, 16.59)
      ..arcToPoint(const Offset(4.5, 16.5),
          radius: const Radius.circular(2.18), clockwise: false),
    Path()
      ..moveTo(9, 12)
      ..arcToPoint(const Offset(11, 8.05), radius: const Radius.circular(22))
      ..arcToPoint(const Offset(22, 2), radius: const Radius.circular(12.88))
      ..cubicTo(22, 4.72, 21.22, 9.5, 16, 13)
      ..arcToPoint(const Offset(12, 15), radius: const Radius.circular(22.4))
      ..close(),
    Path()
      ..moveTo(9, 12)
      ..lineTo(4, 12)
      ..cubicTo(4, 12, 4.55, 8.97, 6, 8)
      ..cubicTo(7.62, 6.92, 11, 8.05, 11, 8.05),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Exhaust flame flickers';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(7, 17);
    canvas.scale(1 - 0.45 * pulse);
    canvas.translate(-7, -17);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
