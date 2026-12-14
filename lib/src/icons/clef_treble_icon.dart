import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ClefTrebleIcon extends DrawIconBase {
  const ClefTrebleIcon({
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
      ..moveTo(10.586, 21.414)
      ..arcToPoint(const Offset(13.964, 19.623),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(11.036, 4.377)
      ..arcToPoint(const Offset(14.414, 5.414),
          radius: const Radius.circular(2), largeArc: true)
      ..cubicTo(12.414, 7.414, 7, 8, 7, 13)
      ..arcToPoint(const Offset(12, 18),
          radius: const Radius.circular(5), clockwise: false)
      ..arcToPoint(const Offset(17, 14),
          radius: const Radius.elliptical(5, 4), clockwise: false)
      ..arcToPoint(const Offset(14, 11),
          radius: const Radius.circular(3), clockwise: false)
      ..arcToPoint(const Offset(11, 13),
          radius: const Radius.elliptical(3, 2), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Clef sways in place';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(pulse * 0.12);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
