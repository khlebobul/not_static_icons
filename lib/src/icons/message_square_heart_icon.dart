import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageSquareHeartIcon extends DrawIconBase {
  const MessageSquareHeartIcon({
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
      ..moveTo(22, 17)
      ..arcToPoint(const Offset(20, 19), radius: const Radius.circular(2))
      ..lineTo(6.828, 19)
      ..arcToPoint(const Offset(5.414, 19.586),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3.212, 21.788)
      ..arcToPoint(const Offset(2, 21.286), radius: const Radius.circular(0.71))
      ..lineTo(2, 5)
      ..arcToPoint(const Offset(4, 3), radius: const Radius.circular(2))
      ..lineTo(20, 3)
      ..arcToPoint(const Offset(22, 5), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(7.5, 9.5)
      ..cubicTo(7.5, 10.187, 7.765, 10.883, 8.197, 11.344)
      ..lineTo(11.206, 14.608)
      ..arcToPoint(const Offset(11.613, 14.922),
          radius: const Radius.circular(1.14), clockwise: false)
      ..arcToPoint(const Offset(12.396, 14.918),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(12.794, 14.608),
          radius: const Radius.circular(1.14), clockwise: false)
      ..lineTo(15.802, 11.344)
      ..arcToPoint(const Offset(16.5, 9.5),
          radius: const Radius.circular(2.77), clockwise: false)
      ..arcToPoint(const Offset(12, 8),
          radius: const Radius.circular(2.5), clockwise: false)
      ..arcToPoint(const Offset(7.5, 9.5),
          radius: const Radius.circular(2.5), clockwise: false),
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
    canvas.translate(12, 11);
    canvas.scale(1 + 0.24 * pulse);
    canvas.translate(-12, -11);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
