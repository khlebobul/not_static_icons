import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MailPenIcon extends DrawIconBase {
  const MailPenIcon({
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
      ..moveTo(15.363, 17.634)
      ..arcToPoint(const Offset(14.857, 18.488),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14.02, 21.358)
      ..arcToPoint(const Offset(14.64, 21.978),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(17.51, 21.141)
      ..arcToPoint(const Offset(18.364, 20.635),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21.377, 17.626)
      ..arcToPoint(const Offset(18.373, 14.622),
          radius: const Radius.circular(1), largeArc: true, clockwise: false)
      ..close(),
    Path()
      ..moveTo(22, 10.38)
      ..lineTo(22, 6)
      ..arcToPoint(const Offset(20, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(2, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 18)
      ..arcToPoint(const Offset(4, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10.25, 20),
    Path()
      ..moveTo(22, 7)
      ..lineTo(13.009, 12.727)
      ..arcToPoint(const Offset(11, 12.727), radius: const Radius.circular(2))
      ..lineTo(2, 7),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pen makes a short stroke';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(-1.4 * pulse, -0.7 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
