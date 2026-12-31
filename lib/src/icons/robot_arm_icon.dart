import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RobotArmIcon extends DrawIconBase {
  const RobotArmIcon({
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
      ..moveTo(12, 21)
      ..lineTo(7.5, 8.322),
    Path()
      ..moveTo(14, 7)
      ..lineTo(15.75, 3.233)
      ..arcToPoint(const Offset(16.412, 3.061),
          radius: const Radius.circular(0.5))
      ..lineTo(20, 5.005),
    Path()
      ..moveTo(20, 8.998)
      ..lineTo(16.412, 10.942)
      ..arcToPoint(const Offset(15.75, 10.77),
          radius: const Radius.circular(0.5))
      ..lineTo(14, 7)
      ..lineTo(8, 7),
    Path()
      ..moveTo(3.486, 21)
      ..lineTo(13.486, 21),
    Path()
      ..moveTo(5, 21)
      ..lineTo(5, 8.732),
    Path()..addOval(Rect.fromCircle(center: const Offset(6, 7), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Claw pivots down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(6, 7);
    canvas.rotate(0.55 * pulse);
    canvas.translate(-6, -7);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
