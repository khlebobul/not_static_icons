import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BrainOffIcon extends DrawIconBase {
  const BrainOffIcon({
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
      ..moveTo(12, 18)
      ..lineTo(12, 12),
    Path()
      ..moveTo(12, 5)
      ..lineTo(12, 6.344),
    Path()
      ..moveTo(17.707, 6.293)
      ..arcToPoint(const Offset(12, 5),
          radius: const Radius.circular(3), largeArc: true, clockwise: false)
      ..arcToPoint(const Offset(7.876, 2.219),
          radius: const Radius.circular(3), clockwise: false),
    Path()
      ..moveTo(17.997, 5.125)
      ..arcToPoint(const Offset(20.523, 10.895),
          radius: const Radius.circular(4)),
    Path()
      ..moveTo(19.644, 19.644)
      ..arcToPoint(const Offset(12, 18), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(4.033, 17.483),
          radius: const Radius.circular(4), largeArc: true),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(20, 10.536)
      ..arcToPoint(const Offset(21.533, 15.876),
          radius: const Radius.circular(4)),
    Path()
      ..moveTo(3.477, 10.895)
      ..arcToPoint(const Offset(5.353, 5.353),
          radius: const Radius.circular(4)),
    Path()
      ..moveTo(6, 18)
      ..arcToPoint(const Offset(4, 10.536), radius: const Radius.circular(4)),
    Path()
      ..moveTo(9, 13)
      ..arcToPoint(const Offset(11.166, 11.5),
          radius: const Radius.circular(4.17), clockwise: false)
      ..arcToPoint(const Offset(11.304, 11.304),
          radius: const Radius.circular(4), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash pulses over the brain';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 - pulse * 0.09;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
