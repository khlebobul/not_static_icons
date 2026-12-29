import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageSquareExclamationPointIcon extends DrawIconBase {
  const MessageSquareExclamationPointIcon({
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
      ..moveTo(12, 15)
      ..lineTo(12.01, 15),
    Path()
      ..moveTo(12, 7)
      ..lineTo(12, 11),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Exclamation stroke jumps';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, -1.7 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
