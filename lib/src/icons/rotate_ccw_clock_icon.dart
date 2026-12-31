import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RotateCcwClockIcon extends DrawIconBase {
  const RotateCcwClockIcon({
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
      ..moveTo(3, 12)
      ..arcToPoint(const Offset(12, 3),
          radius: const Radius.circular(9), largeArc: true, clockwise: false)
      ..arcToPoint(const Offset(5.26, 5.74),
          radius: const Radius.circular(9.75), clockwise: false)
      ..lineTo(3, 8),
    Path()
      ..moveTo(3, 3)
      ..lineTo(3, 8)
      ..lineTo(8, 8),
    Path()
      ..moveTo(12, 7)
      ..lineTo(12, 12)
      ..lineTo(16, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hands turn back';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(-1.7 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
