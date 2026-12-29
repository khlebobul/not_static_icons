import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageSquareLockIcon extends DrawIconBase {
  const MessageSquareLockIcon({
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
      ..moveTo(22, 8.5)
      ..lineTo(22, 5)
      ..arcToPoint(const Offset(20, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 3)
      ..arcToPoint(const Offset(2, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 21.286)
      ..arcToPoint(const Offset(3.212, 21.788),
          radius: const Radius.circular(0.71), clockwise: false)
      ..lineTo(5.414, 19.586)
      ..arcToPoint(const Offset(6.828, 19), radius: const Radius.circular(2))
      ..lineTo(10, 19),
    Path()
      ..moveTo(20, 15)
      ..lineTo(20, 13)
      ..arcToPoint(const Offset(16, 13),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16, 15),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(14, 15, 8, 5), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Shackle presses into the lock';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 15);
    canvas.scale(1, 1 - 0.48 * pulse);
    canvas.translate(0, -15);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
