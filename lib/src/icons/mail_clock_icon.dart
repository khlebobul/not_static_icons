import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MailClockIcon extends DrawIconBase {
  const MailClockIcon({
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
      ..moveTo(17, 15.5)
      ..lineTo(17, 17.2)
      ..lineTo(18, 17.825),
    Path()
      ..moveTo(22, 7)
      ..lineTo(19.756, 8.43),
    Path()
      ..moveTo(22, 9.516)
      ..lineTo(22, 6)
      ..arcToPoint(const Offset(20, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(2, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 18)
      ..arcToPoint(const Offset(4, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8.512, 20),
    Path()
      ..moveTo(9.62, 11.848)
      ..lineTo(2, 7),
    Path()..addOval(Rect.fromCircle(center: const Offset(17, 17), radius: 5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Clock hands advance';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(17, 17);
    canvas.rotate(1.4 * pulse);
    canvas.translate(-17, -17);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
