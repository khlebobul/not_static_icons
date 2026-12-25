import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LassoSelectIcon extends DrawIconBase {
  const LassoSelectIcon({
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
      ..moveTo(7, 22)
      ..arcToPoint(const Offset(5, 18), radius: const Radius.circular(5)),
    Path()
      ..moveTo(7, 16.93)
      ..cubicTo(7.96, 17.36, 8.96, 17.67, 9.99, 17.84),
    Path()
      ..moveTo(3.34, 14)
      ..arcToPoint(const Offset(2, 10), radius: const Radius.circular(6.8))
      ..cubicTo(2, 5.58, 6.48, 2, 12, 2)
      ..cubicTo(17.52, 2, 22, 5.58, 22, 10)
      ..arcToPoint(const Offset(21.67, 12), radius: const Radius.circular(7.2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(5, 16), radius: 2)),
    Path()
      ..moveTo(14.33, 22)
      ..lineTo(14.24, 22)
      ..arcToPoint(const Offset(14, 21.68), radius: const Radius.circular(0.35))
      ..lineTo(14, 11.68)
      ..arcToPoint(const Offset(14.33, 11.34),
          radius: const Radius.circular(0.34))
      ..cubicTo(14.41, 11.34, 14.48, 11.37, 14.54, 11.42)
      ..lineTo(21.88, 17.42)
      ..arcToPoint(const Offset(21.67, 18.01),
          radius: const Radius.circular(0.33))
      ..lineTo(17.18, 18.01)
      ..lineTo(14.61, 21.86)
      ..arcToPoint(const Offset(14.33, 22),
          radius: const Radius.circular(0.35)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pointer moves inside the loop';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(-2 * pulse, -2 * pulse);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
