import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class KanbanIcon extends DrawIconBase {
  const KanbanIcon({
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
      ..lineTo(5, 17),
    Path()
      ..moveTo(12, 3)
      ..lineTo(12, 11),
    Path()
      ..moveTo(19, 3)
      ..lineTo(19, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Columns change length as work shifts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(5, 3);
    canvas.scale(1, 1 - 0.3 * pulse);
    canvas.translate(-5, -3);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(12, 3);
    canvas.scale(1, 1 + 0.8 * pulse);
    canvas.translate(-12, -3);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(19, 3);
    canvas.scale(1, 1 - 0.2 * pulse);
    canvas.translate(-19, -3);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
