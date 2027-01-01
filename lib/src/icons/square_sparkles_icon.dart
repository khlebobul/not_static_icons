import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareSparklesIcon extends DrawIconBase {
  const SquareSparklesIcon({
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
      ..moveTo(11, 15)
      ..lineTo(7, 15),
    Path()
      ..moveTo(15.41, 2.49)
      ..arcToPoint(const Offset(16.59, 2.49),
          radius: const Radius.circular(0.6))
      ..lineTo(17.22, 5.824)
      ..arcToPoint(const Offset(18.176, 6.779),
          radius: const Radius.circular(1.2), clockwise: false)
      ..lineTo(21.51, 7.41)
      ..arcToPoint(const Offset(21.51, 8.59),
          radius: const Radius.circular(0.6))
      ..lineTo(18.176, 9.22)
      ..arcToPoint(const Offset(17.221, 10.176),
          radius: const Radius.circular(1.2), clockwise: false)
      ..lineTo(16.59, 13.51)
      ..arcToPoint(const Offset(15.41, 13.51),
          radius: const Radius.circular(0.6))
      ..lineTo(14.78, 10.176)
      ..arcToPoint(const Offset(13.824, 9.221),
          radius: const Radius.circular(1.2), clockwise: false)
      ..lineTo(10.49, 8.59)
      ..arcToPoint(const Offset(10.49, 7.41),
          radius: const Radius.circular(0.6))
      ..lineTo(13.824, 6.78)
      ..arcToPoint(const Offset(14.779, 5.824),
          radius: const Radius.circular(1.2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(21, 13)
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(11, 3),
    Path()
      ..moveTo(9, 13)
      ..lineTo(9, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sparks blink';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.8 * pulse));
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
  }
}
