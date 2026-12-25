import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CalendarDayLastIcon extends DrawIconBase {
  const CalendarDayLastIcon({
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
      ..moveTo(8, 2)
      ..lineTo(8, 5),
    Path()
      ..moveTo(16, 2)
      ..lineTo(16, 5),
    Path()
      ..moveTo(3, 9)
      ..lineTo(21, 9),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(16.5, 16.5), radius: 0.5)),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Date marker pulses on the last day';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(16.5, 16.5);
    canvas.scale(1 + 0.75 * pulse);
    canvas.translate(-16.5, -16.5);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
