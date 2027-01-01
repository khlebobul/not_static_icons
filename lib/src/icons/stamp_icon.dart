import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StampIcon extends DrawIconBase {
  const StampIcon({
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
      ..moveTo(14, 13)
      ..lineTo(14, 8.5)
      ..cubicTo(14, 7, 15, 7, 15, 5)
      ..arcToPoint(const Offset(9, 5),
          radius: const Radius.circular(3), clockwise: false)
      ..cubicTo(9, 7, 10, 7, 10, 8.5)
      ..lineTo(10, 13),
    Path()
      ..moveTo(20, 15.5)
      ..arcToPoint(const Offset(17.5, 13),
          radius: const Radius.circular(2.5), clockwise: false)
      ..lineTo(6.5, 13)
      ..arcToPoint(const Offset(4, 15.5),
          radius: const Radius.circular(2.5), clockwise: false)
      ..lineTo(4, 17)
      ..arcToPoint(const Offset(5, 18),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(19, 18)
      ..arcToPoint(const Offset(20, 17),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(5, 22)
      ..lineTo(19, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Stamp presses down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 2.0 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
