import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LanguagesIcon extends DrawIconBase {
  const LanguagesIcon({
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
      ..moveTo(5, 8)
      ..lineTo(11, 14),
    Path()
      ..moveTo(4, 14)
      ..lineTo(10, 8)
      ..lineTo(12, 5),
    Path()
      ..moveTo(2, 5)
      ..lineTo(14, 5),
    Path()
      ..moveTo(7, 2)
      ..lineTo(8, 2),
    Path()
      ..moveTo(22, 22)
      ..lineTo(17, 12)
      ..lineTo(12, 22),
    Path()
      ..moveTo(14, 18)
      ..lineTo(20, 18),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Emphasis shifts between characters';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(8, 8);
    canvas.scale(1 - 0.2 * pulse);
    canvas.translate(-8, -8);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(17, 17);
    canvas.scale(1 + 0.07 * pulse);
    canvas.translate(-17, -17);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
