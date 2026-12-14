import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CircleLetterPOffIcon extends DrawIconBase {
  const CircleLetterPOffIcon({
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
      ..moveTo(12, 12)
      ..lineTo(13, 12)
      ..arcToPoint(const Offset(13, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(9.5, 8)
      ..arcToPoint(const Offset(9, 8.5),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(9, 9),
    Path()
      ..moveTo(15.652, 21.31)
      ..arcToPoint(const Offset(2.691, 8.348),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(22, 22)
      ..lineTo(2, 2),
    Path()
      ..moveTo(4.929, 4.929)
      ..arcToPoint(const Offset(21.658, 9.412),
          radius: const Radius.circular(10))
      ..arcToPoint(const Offset(19.07, 19.07),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(9, 14.657)
      ..lineTo(9, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash pulses across the letter';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 - pulse * 0.09;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
