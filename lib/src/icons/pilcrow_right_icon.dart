import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PilcrowRightIcon extends DrawIconBase {
  const PilcrowRightIcon({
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
      ..moveTo(10, 3)
      ..lineTo(10, 14),
    Path()
      ..moveTo(10, 9)
      ..lineTo(7, 9)
      ..arcToPoint(const Offset(7, 3), radius: const Radius.circular(1))
      ..lineTo(15, 3),
    Path()
      ..moveTo(14, 3)
      ..lineTo(14, 14),
    Path()
      ..moveTo(18, 14)
      ..lineTo(22, 18)
      ..lineTo(2, 18),
    Path()
      ..moveTo(22, 18)
      ..lineTo(18, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow points right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0.5 * pulse, 0);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
