import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GridLinesHorizontalIcon extends DrawIconBase {
  const GridLinesHorizontalIcon({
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
      ..moveTo(3, 9)
      ..lineTo(21, 9),
    Path()
      ..moveTo(3, 15)
      ..lineTo(21, 15),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Horizontal guides spread apart';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, -2 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, 2 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
