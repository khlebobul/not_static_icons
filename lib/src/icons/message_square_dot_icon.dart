import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageSquareDotIcon extends DrawIconBase {
  const MessageSquareDotIcon({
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
      ..moveTo(12.7, 3)
      ..lineTo(4, 3)
      ..arcToPoint(const Offset(2, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 21.286)
      ..arcToPoint(const Offset(3.212, 21.788),
          radius: const Radius.circular(0.71), clockwise: false)
      ..lineTo(5.414, 19.586)
      ..arcToPoint(const Offset(6.828, 19), radius: const Radius.circular(2))
      ..lineTo(20, 19)
      ..arcToPoint(const Offset(22, 17),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 12.3),
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 6), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Notification dot pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(19, 6);
    canvas.scale(1 - 0.44 * pulse);
    canvas.translate(-19, -6);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
