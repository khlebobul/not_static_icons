import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PlaneLandingIcon extends DrawIconBase {
  const PlaneLandingIcon({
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
      ..moveTo(2, 22)
      ..lineTo(22, 22),
    Path()
      ..moveTo(3.77, 10.77)
      ..lineTo(2, 9)
      ..lineTo(4, 4.5)
      ..lineTo(5.1, 5.05)
      ..cubicTo(5.65, 5.33, 6, 5.89, 6, 6.5)
      ..cubicTo(6, 7.11, 6.35, 7.67, 6.9, 7.95)
      ..lineTo(8, 8.5)
      ..lineTo(11, 2.5)
      ..lineTo(12.05, 3.03)
      ..arcToPoint(const Offset(13.14, 4.55), radius: const Radius.circular(2))
      ..lineTo(13.86, 9.95)
      ..arcToPoint(const Offset(14.95, 11.47),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19.35, 13.67)
      ..cubicTo(19.77, 13.89, 20.13, 14.22, 20.36, 14.63)
      ..lineTo(20.96, 15.66)
      ..cubicTo(21.45, 16.54, 20.9, 17.64, 19.9, 17.76)
      ..lineTo(18.72, 17.91)
      ..cubicTo(18.25, 17.97, 17.77, 17.89, 17.35, 17.67)
      ..lineTo(4.29, 11.15)
      ..arcToPoint(const Offset(3.77, 10.77), radius: const Radius.circular(2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plane descends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(0.5 * pulse, 1.2 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
