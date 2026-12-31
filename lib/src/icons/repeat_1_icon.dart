import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Repeat1Icon extends DrawIconBase {
  const Repeat1Icon({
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
      ..moveTo(17, 2)
      ..lineTo(21, 6)
      ..lineTo(17, 10),
    Path()
      ..moveTo(3, 11)
      ..lineTo(3, 10)
      ..arcToPoint(const Offset(7, 6), radius: const Radius.circular(4))
      ..lineTo(21, 6),
    Path()
      ..moveTo(7, 22)
      ..lineTo(3, 18)
      ..lineTo(7, 14),
    Path()
      ..moveTo(21, 13)
      ..lineTo(21, 14)
      ..arcToPoint(const Offset(17, 18), radius: const Radius.circular(4))
      ..lineTo(3, 18),
    Path()
      ..moveTo(11, 10)
      ..lineTo(12, 10)
      ..lineTo(12, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'One pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 + 0.45 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
