import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BowlChopsticksIcon extends DrawIconBase {
  const BowlChopsticksIcon({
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
      ..moveTo(14, 12)
      ..lineTo(18, 3),
    Path()
      ..moveTo(22, 5)
      ..lineTo(18, 12),
    Path()
      ..moveTo(4, 12)
      ..arcToPoint(const Offset(3.01, 13.133),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(12, 21),
          radius: const Radius.circular(9), clockwise: false)
      ..arcToPoint(const Offset(20.99, 13.133),
          radius: const Radius.circular(9), clockwise: false)
      ..arcToPoint(const Offset(20, 12),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(5, 11.95)
      ..arcToPoint(const Offset(10, 11.95),
          radius: const Radius.circular(3.5), largeArc: true),
    Path()
      ..moveTo(7, 21)
      ..lineTo(17, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Chopsticks tilt toward the bowl';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(14, 12);
    canvas.rotate(-.45 * pulse);
    canvas.translate(-14, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(18, 12);
    canvas.rotate(-.37 * pulse);
    canvas.translate(-18, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
