import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ChevronsFromAxisHorizontalIcon extends DrawIconBase {
  const ChevronsFromAxisHorizontalIcon({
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
      ..moveTo(22, 12)
      ..lineTo(2, 12),
    Path()
      ..moveTo(8, 17)
      ..lineTo(12, 21)
      ..lineTo(16, 17),
    Path()
      ..moveTo(8, 7)
      ..lineTo(12, 3)
      ..lineTo(16, 7),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Both sides move away from the axis';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(0, pulse * -0.75);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, pulse * 0.75);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
