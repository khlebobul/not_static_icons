import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class IvBagIcon extends DrawIconBase {
  const IvBagIcon({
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
      ..moveTo(12, 18)
      ..lineTo(12, 20)
      ..arcToPoint(const Offset(14, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 22),
    Path()
      ..moveTo(6, 11)
      ..cubicTo(6.72, 11.5, 7.44, 12, 9, 12)
      ..cubicTo(12, 12, 12, 10, 15, 10)
      ..cubicTo(16.56, 10, 17.28, 10.5, 18, 11),
    Path()
      ..moveTo(9.293, 3)
      ..cubicTo(9.746, 3, 10.18, 2.82, 10.5, 2.5)
      ..cubicTo(10.82, 2.18, 11.254, 2, 11.707, 2)
      ..lineTo(12.293, 2)
      ..cubicTo(12.746, 2, 13.18, 2.18, 13.5, 2.5)
      ..cubicTo(13.82, 2.82, 14.254, 3, 14.707, 3)
      ..lineTo(16, 3)
      ..arcToPoint(const Offset(18, 5), radius: const Radius.circular(2))
      ..lineTo(18, 16)
      ..arcToPoint(const Offset(16, 18), radius: const Radius.circular(2))
      ..lineTo(8, 18)
      ..arcToPoint(const Offset(6, 16), radius: const Radius.circular(2))
      ..lineTo(6, 5)
      ..arcToPoint(const Offset(8, 3), radius: const Radius.circular(2))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Fluid level rises inside the bag';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -2 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
