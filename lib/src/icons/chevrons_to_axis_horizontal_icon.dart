import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ChevronsToAxisHorizontalIcon extends DrawIconBase {
  const ChevronsToAxisHorizontalIcon({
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
      ..moveTo(16, 21)
      ..lineTo(12, 17)
      ..lineTo(8, 21),
    Path()
      ..moveTo(16, 3)
      ..lineTo(12, 7)
      ..lineTo(8, 3),
    Path()
      ..moveTo(22, 12)
      ..lineTo(2, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Both sides move toward the axis';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, pulse * 0.85);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, pulse * -0.85);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
