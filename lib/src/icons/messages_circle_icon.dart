import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessagesCircleIcon extends DrawIconBase {
  const MessagesCircleIcon({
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
      ..moveTo(19.95, 10.05)
      ..arcToPoint(const Offset(21.362, 17.922),
          radius: const Radius.circular(7))
      ..arcToPoint(const Offset(21.304, 18.709),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(21.979, 20.798)
      ..arcToPoint(const Offset(20.743, 21.966),
          radius: const Radius.circular(1))
      ..lineTo(18.588, 21.335)
      ..arcToPoint(const Offset(17.843, 21.395),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(10.05, 19.95),
          radius: const Radius.circular(7)),
    Path()
      ..moveTo(2.696, 12.708)
      ..arcToPoint(const Offset(2.638, 11.923),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(6.156, 15.396),
          radius: const Radius.circular(7), largeArc: true)
      ..arcToPoint(const Offset(5.412, 15.335),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(3.257, 15.965)
      ..arcToPoint(const Offset(2.021, 14.798),
          radius: const Radius.circular(1))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription =>
      'Front bubble slides toward the other message';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(1.6 * pulse, 1.6 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
