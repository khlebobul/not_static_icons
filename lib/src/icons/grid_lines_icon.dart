import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GridLinesIcon extends DrawIconBase {
  const GridLinesIcon({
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
    Path()
      ..moveTo(9, 3)
      ..lineTo(9, 21),
    Path()
      ..moveTo(15, 3)
      ..lineTo(15, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Grid expands from the center';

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
    canvas.save();
    canvas.translate(-2 * pulse, 0);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(2 * pulse, 0);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
