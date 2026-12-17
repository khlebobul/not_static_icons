import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HandsFoldedIcon extends DrawIconBase {
  const HandsFoldedIcon({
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
      ..moveTo(12, 14)
      ..lineTo(12, 4)
      ..arcToPoint(const Offset(8, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 7)
      ..cubicTo(8, 8.5, 7, 10, 7, 11)
      ..lineTo(7, 12)
      ..cubicTo(7, 13, 6.333, 13.667, 6, 14)
      ..lineTo(2.5, 17.5),
    Path()
      ..moveTo(12, 4)
      ..arcToPoint(const Offset(16, 4), radius: const Radius.circular(2))
      ..lineTo(16, 7)
      ..cubicTo(16, 8.5, 17, 10, 17, 11)
      ..lineTo(17, 12)
      ..cubicTo(17, 13, 17.667, 13.667, 18, 14)
      ..lineTo(21.5, 17.5),
    Path()
      ..moveTo(17.5, 21.5)
      ..lineTo(13.172, 17.172)
      ..arcToPoint(const Offset(12, 14.343), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(10.828, 17.172),
          radius: const Radius.circular(4))
      ..lineTo(6.5, 21.5),
    Path()
      ..moveTo(2, 17)
      ..lineTo(7, 22),
    Path()
      ..moveTo(22, 17)
      ..lineTo(17, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hands bow together';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 22);
    canvas.scale(1 - .1 * pulse, 1 - .2 * pulse);
    canvas.translate(-12, -22);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
