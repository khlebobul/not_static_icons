import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CalendarChevronsLeftIcon extends DrawIconBase {
  const CalendarChevronsLeftIcon({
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
      ..moveTo(11, 21)
      ..lineTo(8, 18)
      ..lineTo(11, 15),
    Path()
      ..moveTo(16, 2)
      ..lineTo(16, 5),
    Path()
      ..moveTo(21, 9)
      ..lineTo(3, 9),
    Path()
      ..moveTo(3, 11.5)
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2))
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(15, 21),
    Path()
      ..moveTo(5, 21)
      ..lineTo(2, 18)
      ..lineTo(5, 15),
    Path()
      ..moveTo(8, 2)
      ..lineTo(8, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow shapes slide left and return';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(-0.45 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
