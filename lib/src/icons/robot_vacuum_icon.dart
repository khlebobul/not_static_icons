import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RobotVacuumIcon extends DrawIconBase {
  const RobotVacuumIcon({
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
      ..moveTo(11, 17)
      ..lineTo(13, 17),
    Path()
      ..moveTo(12, 12)
      ..lineTo(12.01, 12),
    Path()
      ..moveTo(17, 12)
      ..arcToPoint(const Offset(7, 12),
          radius: const Radius.circular(5), clockwise: false),
    Path()
      ..moveTo(19, 2)
      ..lineTo(19, 4.8),
    Path()
      ..moveTo(2, 5)
      ..lineTo(4.8, 5),
    Path()
      ..moveTo(22, 5)
      ..lineTo(19.2, 5),
    Path()
      ..moveTo(5, 2)
      ..lineTo(5, 4.8),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Vacuum turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(1.3 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
