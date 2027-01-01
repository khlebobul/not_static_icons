import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScrewdriverIcon extends DrawIconBase {
  const ScrewdriverIcon({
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
      ..moveTo(17, 7)
      ..lineTo(19.75, 7)
      ..arcToPoint(const Offset(20.624, 6.485),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(21.874, 4.232)
      ..arcToPoint(const Offset(21.706, 3.038),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(20.956, 2.291)
      ..arcToPoint(const Offset(19.915, 2.058),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(17.515, 3.376)
      ..arcToPoint(const Offset(17, 4.25),
          radius: const Radius.circular(1), clockwise: false)
      ..close()
      ..lineTo(12, 12),
    Path()
      ..moveTo(9.648, 11.351)
      ..arcToPoint(const Offset(11.351, 11.351),
          radius: const Radius.circular(1.2))
      ..lineTo(12.646, 12.648)
      ..arcToPoint(const Offset(12.646, 14.352),
          radius: const Radius.circular(1.2))
      ..lineTo(12.334, 14.664)
      ..cubicTo(12.07, 14.928, 11.729, 15.094, 11.394, 15.259)
      ..arcToPoint(const Offset(10.259, 16.395),
          radius: const Radius.circular(2.5), clockwise: false)
      ..cubicTo(10.093, 16.73, 9.927, 17.072, 9.662, 17.335)
      ..lineTo(5.623, 21.38)
      ..arcToPoint(const Offset(2.161, 19.068),
          radius: const Radius.circular(2.1))
      ..arcToPoint(const Offset(2.621, 18.38),
          radius: const Radius.circular(2.1))
      ..lineTo(6.661, 14.338)
      ..cubicTo(6.925, 14.073, 7.268, 13.906, 7.604, 13.741)
      ..arcToPoint(const Offset(8.74, 12.604),
          radius: const Radius.circular(2.5), clockwise: false)
      ..cubicTo(8.906, 12.267, 9.073, 11.924, 9.338, 11.659)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Handle presses toward tip';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(3.0, 21.0);
    canvas.scale(1 - 0.15 * pulse);
    canvas.translate(-3.0, -21.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
