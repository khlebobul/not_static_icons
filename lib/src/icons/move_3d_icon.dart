import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Move3DIcon extends DrawIconBase {
  const Move3DIcon({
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
      ..moveTo(5, 3)
      ..lineTo(5, 19)
      ..lineTo(21, 19),
    Path()
      ..moveTo(5, 19)
      ..lineTo(11, 13),
    Path()
      ..moveTo(2, 6)
      ..lineTo(5, 3)
      ..lineTo(8, 6),
    Path()
      ..moveTo(18, 16)
      ..lineTo(21, 19)
      ..lineTo(18, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Depth axis extends from the origin';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(5, 19);
    canvas.scale(1 + 0.55 * pulse);
    canvas.translate(-5, -19);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
