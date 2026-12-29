import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageCircleReplyIcon extends DrawIconBase {
  const MessageCircleReplyIcon({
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
      ..moveTo(8, 12)
      ..lineTo(14, 12)
      ..arcToPoint(const Offset(16, 14), radius: const Radius.circular(2))
      ..lineTo(16, 15),
    Path()
      ..moveTo(11, 15)
      ..lineTo(8, 12)
      ..lineTo(11, 9),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Reply arrow nudges left';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(-2 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
