import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ElevatorIcon extends DrawIconBase {
  const ElevatorIcon({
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
      ..moveTo(18, 10)
      ..lineTo(20, 8)
      ..lineTo(22, 10),
    Path()
      ..moveTo(18, 14)
      ..lineTo(20, 16)
      ..lineTo(22, 14),
    Path()
      ..moveTo(2, 19)
      ..lineTo(16, 19),
    Path()
      ..moveTo(4, 19)
      ..lineTo(4, 7)
      ..arcToPoint(const Offset(6, 5), radius: const Radius.circular(2))
      ..lineTo(12, 5)
      ..arcToPoint(const Offset(14, 7), radius: const Radius.circular(2))
      ..lineTo(14, 19),
    Path()
      ..moveTo(9, 5)
      ..lineTo(9, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Floor arrows travel up and down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(0, -3 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, 3 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
