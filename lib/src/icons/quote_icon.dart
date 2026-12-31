import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class QuoteIcon extends DrawIconBase {
  const QuoteIcon({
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
      ..moveTo(16, 3)
      ..arcToPoint(const Offset(14, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14, 11)
      ..arcToPoint(const Offset(16, 13),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(17, 14), radius: const Radius.circular(1))
      ..lineTo(17, 15)
      ..arcToPoint(const Offset(15, 17), radius: const Radius.circular(2))
      ..arcToPoint(const Offset(14, 18),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14, 20)
      ..arcToPoint(const Offset(15, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(21, 15),
          radius: const Radius.circular(6), clockwise: false)
      ..lineTo(21, 5)
      ..arcToPoint(const Offset(19, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 11)
      ..arcToPoint(const Offset(5, 13),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(6, 14), radius: const Radius.circular(1))
      ..lineTo(6, 15)
      ..arcToPoint(const Offset(4, 17), radius: const Radius.circular(2))
      ..arcToPoint(const Offset(3, 18),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(3, 20)
      ..arcToPoint(const Offset(4, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(10, 15),
          radius: const Radius.circular(6), clockwise: false)
      ..lineTo(10, 5)
      ..arcToPoint(const Offset(8, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Quotes rise';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, -pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
