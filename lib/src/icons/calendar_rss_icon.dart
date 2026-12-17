import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CalendarRssIcon extends DrawIconBase {
  const CalendarRssIcon({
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
      ..moveTo(13, 13)
      ..arcToPoint(const Offset(21, 21), radius: const Radius.circular(8)),
    Path()
      ..moveTo(13, 17)
      ..arcToPoint(const Offset(17, 21), radius: const Radius.circular(4)),
    Path()
      ..moveTo(13, 21)
      ..lineTo(13.01, 21),
    Path()
      ..moveTo(16, 2)
      ..lineTo(16, 5),
    Path()
      ..moveTo(21, 12.05)
      ..lineTo(21, 5)
      ..arcToPoint(const Offset(19, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(9, 21),
    Path()
      ..moveTo(3, 9)
      ..lineTo(21, 9),
    Path()
      ..moveTo(8, 2)
      ..lineTo(8, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Signal arcs spread from the corner';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(13, 21);
    canvas.scale(1 - .3 * pulse);
    canvas.translate(-13, -21);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
