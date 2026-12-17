import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HandFistIcon extends DrawIconBase {
  const HandFistIcon({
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
      ..moveTo(12.035, 17.012)
      ..arcToPoint(const Offset(9.035, 14.012),
          radius: const Radius.circular(3), clockwise: false)
      ..lineTo(8.724, 14.01)
      ..arcToPoint(const Offset(8.219, 12.781),
          radius: const Radius.circular(0.72))
      ..lineTo(9.414, 11.586)
      ..arcToPoint(const Offset(10.828, 11), radius: const Radius.circular(2))
      ..lineTo(12, 11)
      ..arcToPoint(const Offset(12, 7),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(9.243, 7)
      ..arcToPoint(const Offset(7.121, 7.879),
          radius: const Radius.circular(3), clockwise: false)
      ..lineTo(4.414, 10.586)
      ..arcToPoint(const Offset(3, 14),
          radius: const Radius.circular(4.83), clockwise: false)
      ..arcToPoint(const Offset(11, 22),
          radius: const Radius.circular(8), clockwise: false)
      ..lineTo(13, 22)
      ..arcToPoint(const Offset(21, 14),
          radius: const Radius.circular(8), clockwise: false)
      ..lineTo(21, 7)
      ..arcToPoint(const Offset(17, 7),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(17, 9)
      ..arcToPoint(const Offset(21, 9),
          radius: const Radius.circular(2), largeArc: true, clockwise: false),
    Path()
      ..moveTo(13.888, 9.662)
      ..arcToPoint(const Offset(17, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 5)
      ..arcToPoint(const Offset(13, 5),
          radius: const Radius.circular(2), largeArc: true, clockwise: false),
    Path()
      ..moveTo(9, 5)
      ..arcToPoint(const Offset(5, 5),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(5, 10),
    Path()
      ..moveTo(9, 7)
      ..lineTo(9, 4)
      ..arcToPoint(const Offset(13, 4),
          radius: const Radius.circular(2), largeArc: true)
      ..lineTo(13, 7.268),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Fist draws back and punches upward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, -0.7 * pulse);
    canvas.translate(12, 12);
    canvas.scale(1 - .14 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
