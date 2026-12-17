import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HockeyStickIcon extends DrawIconBase {
  const HockeyStickIcon({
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
      ..moveTo(11, 4)
      ..lineTo(11, 8)
      ..cubicTo(11, 9.1, 8.975, 10, 6.5, 10)
      ..cubicTo(4.025, 10, 2, 9.1, 2, 8)
      ..lineTo(2, 4),
    Path()
      ..moveTo(18.21, 3.106)
      ..arcToPoint(const Offset(21.789, 4.895),
          radius: const Radius.circular(2))
      ..lineTo(14.894, 18.684)
      ..arcToPoint(const Offset(9.529, 22), radius: const Radius.circular(6))
      ..lineTo(4.5, 22)
      ..arcToPoint(const Offset(4.5, 17), radius: const Radius.circular(1))
      ..lineTo(10.028, 17)
      ..arcToPoint(const Offset(11.816, 15.895),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(18.59, 11.295)
      ..lineTo(15.012, 9.506),
    Path()
      ..moveTo(20.79, 6.895)
      ..lineTo(17.212, 5.106),
    Path()
      ..moveTo(7, 17)
      ..lineTo(7, 22),
    Path()
      ..addOval(
          Rect.fromCenter(center: const Offset(6.5, 4), width: 9, height: 4)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Puck slides past the stick';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(3.7 * pulse, 2 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
