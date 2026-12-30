import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PaperBagIcon extends DrawIconBase {
  const PaperBagIcon({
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
      ..moveTo(5.364, 3.848)
      ..cubicTo(4, 6, 3, 9.652, 3, 12.652)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 21)
      ..arcToPoint(const Offset(21, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 14)
      ..cubicTo(21, 11.666, 19.184, 9.332, 18.378, 6.998),
    Path()
      ..moveTo(7, 3)
      ..lineTo(18.379, 3)
      ..arcToPoint(const Offset(20.168, 4.106),
          radius: const Radius.circular(2))
      ..lineTo(20.891, 5.553)
      ..arcToPoint(const Offset(19.997, 7), radius: const Radius.circular(1))
      ..lineTo(11.472, 7)
      ..arcToPoint(const Offset(9.683, 5.894), radius: const Radius.circular(2))
      ..lineTo(8.79, 4.105)
      ..arcToPoint(const Offset(5.211, 5.894),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(7.472, 10.416)
      ..arcToPoint(const Offset(8, 12.652), radius: const Radius.circular(5))
      ..lineTo(8, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Bag compresses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 22);
    canvas.scale(1, 1 - 0.13 * pulse);
    canvas.translate(-12, -22);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
