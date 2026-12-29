import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MailDotIcon extends DrawIconBase {
  const MailDotIcon({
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
      ..moveTo(12.674, 4)
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(2, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 18)
      ..arcToPoint(const Offset(4, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 20)
      ..arcToPoint(const Offset(22, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 13.325),
    Path()
      ..moveTo(2, 7)
      ..lineTo(11, 12.701)
      ..arcToPoint(const Offset(13, 12.701),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14.084, 12.015),
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 7), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Notification dot pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(19, 7);
    canvas.scale(1 - 0.44 * pulse);
    canvas.translate(-19, -7);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
