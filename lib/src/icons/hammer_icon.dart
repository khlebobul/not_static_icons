import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HammerIcon extends DrawIconBase {
  const HammerIcon({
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
      ..moveTo(15, 12)
      ..lineTo(5.627, 21.373)
      ..arcToPoint(const Offset(2.626, 18.373),
          radius: const Radius.circular(1))
      ..lineTo(12, 9),
    Path()
      ..moveTo(18, 15)
      ..lineTo(22, 11),
    Path()
      ..moveTo(21.5, 11.5)
      ..lineTo(19.586, 9.586)
      ..arcToPoint(const Offset(19, 8.172), radius: const Radius.circular(2))
      ..lineTo(19, 7.828)
      ..arcToPoint(const Offset(18.414, 6.414),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16.757, 4.757)
      ..arcToPoint(const Offset(12.516, 3),
          radius: const Radius.circular(6), clockwise: false)
      ..lineTo(9, 3)
      ..lineTo(10.243, 4.243)
      ..arcToPoint(const Offset(12, 8.485), radius: const Radius.circular(6))
      ..lineTo(12, 10)
      ..lineTo(14, 12)
      ..lineTo(15.172, 12)
      ..arcToPoint(const Offset(16.586, 12.586),
          radius: const Radius.circular(2))
      ..lineTo(18.5, 14.5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hammer swings down from the grip';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(5, 19);
    canvas.rotate(.16 * pulse);
    canvas.translate(-5, -19);
    canvas.translate(12, 12);
    canvas.scale(1 - .12 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
