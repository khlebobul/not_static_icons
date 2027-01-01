import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareDashedKanbanIcon extends DrawIconBase {
  const SquareDashedKanbanIcon({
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
      ..moveTo(8, 7)
      ..lineTo(8, 14),
    Path()
      ..moveTo(12, 7)
      ..lineTo(12, 11),
    Path()
      ..moveTo(16, 7)
      ..lineTo(16, 16),
    Path()
      ..moveTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(9, 3)
      ..lineTo(10, 3),
    Path()
      ..moveTo(14, 3)
      ..lineTo(15, 3),
    Path()
      ..moveTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2)),
    Path()
      ..moveTo(21, 9)
      ..lineTo(21, 10),
    Path()
      ..moveTo(21, 14)
      ..lineTo(21, 15),
    Path()
      ..moveTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2)),
    Path()
      ..moveTo(14, 21)
      ..lineTo(15, 21),
    Path()
      ..moveTo(9, 21)
      ..lineTo(10, 21),
    Path()
      ..moveTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2)),
    Path()
      ..moveTo(3, 14)
      ..lineTo(3, 15),
    Path()
      ..moveTo(3, 9)
      ..lineTo(3, 10),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Bars grow';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.drawPath(_paths[11], paint);
    canvas.drawPath(_paths[12], paint);
    canvas.drawPath(_paths[13], paint);
    canvas.drawPath(_paths[14], paint);
    canvas.save();
    canvas.translate(12.0, 7.0);
    canvas.scale(1, 1 + 0.3 * pulse);
    canvas.translate(-12.0, -7.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
