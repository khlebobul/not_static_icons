import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScrollTextIcon extends DrawIconBase {
  const ScrollTextIcon({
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
      ..moveTo(15, 12)
      ..lineTo(10, 12),
    Path()
      ..moveTo(15, 8)
      ..lineTo(10, 8),
    Path()
      ..moveTo(19, 17)
      ..lineTo(19, 5)
      ..arcToPoint(const Offset(17, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 3),
    Path()
      ..moveTo(8, 21)
      ..lineTo(20, 21)
      ..arcToPoint(const Offset(22, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 18)
      ..arcToPoint(const Offset(21, 17),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11, 17)
      ..arcToPoint(const Offset(10, 18),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(10, 19)
      ..arcToPoint(const Offset(6, 19),
          radius: const Radius.circular(2), largeArc: true)
      ..lineTo(6, 5)
      ..arcToPoint(const Offset(2, 5),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(2, 7)
      ..arcToPoint(const Offset(3, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lines scroll down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, 2.0 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
