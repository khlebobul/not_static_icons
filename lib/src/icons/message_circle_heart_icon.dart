import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageCircleHeartIcon extends DrawIconBase {
  const MessageCircleHeartIcon({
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
    Path()
      ..moveTo(7.828, 13.07)
      ..arcToPoint(const Offset(12, 8.764), radius: const Radius.circular(3))
      ..arcToPoint(const Offset(17.004, 10.988),
          radius: const Radius.circular(3))
      ..arcToPoint(const Offset(16.172, 13.071),
          radius: const Radius.circular(3))
      ..lineTo(12.725, 16.691)
      ..arcToPoint(const Offset(11.275, 16.69),
          radius: const Radius.circular(1))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Heart beats inside the bubble';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 + 0.24 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
