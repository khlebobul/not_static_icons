import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageCircleOffIcon extends DrawIconBase {
  const MessageCircleOffIcon({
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
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(4.93, 4.929)
      ..arcToPoint(const Offset(2.992, 16.341),
          radius: const Radius.circular(10), clockwise: false)
      ..arcToPoint(const Offset(3.086, 17.508),
          radius: const Radius.circular(2))
      ..lineTo(2.021, 20.798)
      ..arcToPoint(const Offset(3.257, 21.966),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6.67, 20.968)
      ..arcToPoint(const Offset(7.769, 21.06), radius: const Radius.circular(2))
      ..arcToPoint(const Offset(19.071, 19.071),
          radius: const Radius.circular(10), clockwise: false),
    Path()
      ..moveTo(8.35, 2.69)
      ..arcToPoint(const Offset(21.3, 15.65),
          radius: const Radius.circular(10)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
