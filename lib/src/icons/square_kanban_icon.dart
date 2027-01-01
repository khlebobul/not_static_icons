import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareKanbanIcon extends DrawIconBase {
  const SquareKanbanIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
    Path()
      ..moveTo(8, 7)
      ..lineTo(8, 14),
    Path()
      ..moveTo(12, 7)
      ..lineTo(12, 11),
    Path()
      ..moveTo(16, 7)
      ..lineTo(16, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Bars grow';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12.0, 7.0);
    canvas.scale(1, 1 + 0.3 * pulse);
    canvas.translate(-12.0, -7.0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
