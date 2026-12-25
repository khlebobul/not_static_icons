import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CalendarDotIcon extends DrawIconBase {
  const CalendarDotIcon({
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
      ..moveTo(16, 5)
      ..lineTo(16, 2),
    Path()
      ..moveTo(21, 11.675)
      ..lineTo(21, 5)
      ..arcToPoint(const Offset(19, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(11.675, 21),
    Path()
      ..moveTo(3, 9)
      ..lineTo(21, 9),
    Path()
      ..moveTo(8, 2)
      ..lineTo(8, 5),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 18), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Reminder dot pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(18, 18);
    canvas.scale(1 - 0.4 * pulse);
    canvas.translate(-18, -18);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
