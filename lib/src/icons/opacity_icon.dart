import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class OpacityIcon extends DrawIconBase {
  const OpacityIcon({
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
      ..moveTo(12, 3)
      ..lineTo(12.01, 3),
    Path()
      ..moveTo(12, 9)
      ..lineTo(12.01, 9),
    Path()
      ..moveTo(15, 6)
      ..lineTo(15.01, 6),
    Path()
      ..moveTo(18, 3)
      ..lineTo(18.01, 3),
    Path()
      ..moveTo(21, 6)
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(6, 21),
    Path()
      ..moveTo(3, 12)
      ..lineTo(3.01, 12),
    Path()
      ..moveTo(3, 18)
      ..lineTo(3.01, 18),
    Path()
      ..moveTo(3, 6)
      ..lineTo(3.01, 6),
    Path()
      ..moveTo(6, 15)
      ..lineTo(6.01, 15),
    Path()
      ..moveTo(6, 3)
      ..lineTo(6.01, 3),
    Path()
      ..moveTo(6, 9)
      ..lineTo(6.01, 9),
    Path()
      ..moveTo(9, 12)
      ..lineTo(9.01, 12),
    Path()
      ..moveTo(9, 6)
      ..lineTo(9.01, 6),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Dots fade and return';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[4], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.75 * pulse));
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.drawPath(_paths[11], paint);
    canvas.drawPath(_paths[12], paint);
  }
}
