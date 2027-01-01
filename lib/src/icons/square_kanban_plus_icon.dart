import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareKanbanPlusIcon extends DrawIconBase {
  const SquareKanbanPlusIcon({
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
      ..moveTo(12, 7)
      ..lineTo(12, 11),
    Path()
      ..moveTo(12.354, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2))
      ..lineTo(21, 12.354),
    Path()
      ..moveTo(15, 18)
      ..lineTo(21, 18),
    Path()
      ..moveTo(16, 7)
      ..lineTo(16, 11.536),
    Path()
      ..moveTo(18, 21)
      ..lineTo(18, 15),
    Path()
      ..moveTo(8, 7)
      ..lineTo(8, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(18.0, 18.0);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-18.0, -18.0);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
