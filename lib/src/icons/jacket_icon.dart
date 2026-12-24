import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class JacketIcon extends DrawIconBase {
  const JacketIcon({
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
      ..moveTo(11, 2)
      ..arcToPoint(const Offset(8, 5),
          radius: const Radius.circular(3), clockwise: false)
      ..cubicTo(8, 7.6, 12, 9.4, 12, 12)
      ..cubicTo(12, 9.4, 16, 7.6, 16, 5)
      ..arcToPoint(const Offset(13, 2),
          radius: const Radius.circular(3), clockwise: false),
    Path()
      ..moveTo(12, 12)
      ..lineTo(12, 22),
    Path()
      ..moveTo(18, 10)
      ..lineTo(18, 20)
      ..arcToPoint(const Offset(16, 22), radius: const Radius.circular(2))
      ..lineTo(8, 22)
      ..arcToPoint(const Offset(6, 20), radius: const Radius.circular(2))
      ..lineTo(6, 10),
    Path()
      ..moveTo(18, 17)
      ..lineTo(16, 17),
    Path()
      ..moveTo(18, 20)
      ..lineTo(21, 20)
      ..arcToPoint(const Offset(22, 19),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(22, 9)
      ..arcToPoint(const Offset(15, 2),
          radius: const Radius.circular(7), clockwise: false)
      ..lineTo(9, 2)
      ..arcToPoint(const Offset(2, 9),
          radius: const Radius.circular(7), clockwise: false)
      ..lineTo(2, 19)
      ..arcToPoint(const Offset(3, 20),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6, 20),
    Path()
      ..moveTo(6, 17)
      ..lineTo(8, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Zipper slides down from the collar';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(12, 22);
    canvas.scale(1, 1 - 0.45 * pulse);
    canvas.translate(-12, -22);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
