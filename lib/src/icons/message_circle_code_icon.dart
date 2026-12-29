import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageCircleCodeIcon extends DrawIconBase {
  const MessageCircleCodeIcon({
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
      ..moveTo(10, 9)
      ..lineTo(7, 12)
      ..lineTo(10, 15),
    Path()
      ..moveTo(14, 15)
      ..lineTo(17, 12)
      ..lineTo(14, 9),
    Path()
      ..moveTo(2.992, 16.342)
      ..arcToPoint(const Offset(3.086, 17.509),
          radius: const Radius.circular(2))
      ..lineTo(2.021, 20.799)
      ..arcToPoint(const Offset(3.257, 21.967),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6.67, 20.969)
      ..arcToPoint(const Offset(7.769, 21.061),
          radius: const Radius.circular(2))
      ..arcToPoint(const Offset(2.992, 16.342),
          radius: const Radius.circular(10), largeArc: true, clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Code brackets spread apart';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(-1.7 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(1.7 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
