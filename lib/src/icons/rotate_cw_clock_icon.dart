import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RotateCwClockIcon extends DrawIconBase {
  const RotateCwClockIcon({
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
      ..moveTo(12, 7)
      ..lineTo(12, 12)
      ..lineTo(16, 14),
    Path()
      ..moveTo(16, 8)
      ..lineTo(21, 8)
      ..lineTo(21, 3),
    Path()
      ..moveTo(21, 8)
      ..lineTo(18.7, 5.7)
      ..arcToPoint(const Offset(12, 3),
          radius: const Radius.circular(9.7), clockwise: false)
      ..arcToPoint(const Offset(21, 12),
          radius: const Radius.circular(9), largeArc: true, clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hands turn forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(1.7 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
