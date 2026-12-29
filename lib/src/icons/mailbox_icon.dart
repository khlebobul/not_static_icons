import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MailboxIcon extends DrawIconBase {
  const MailboxIcon({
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
      ..lineTo(4, 19)
      ..arcToPoint(const Offset(2, 17), radius: const Radius.circular(2))
      ..lineTo(2, 9.5)
      ..cubicTo(2, 7, 4, 5, 6.5, 5)
      ..lineTo(18, 5)
      ..cubicTo(20.2, 5, 22, 6.8, 22, 9)
      ..close(),
    Path()
      ..moveTo(15, 9)
      ..lineTo(18, 9)
      ..lineTo(18, 11),
    Path()
      ..moveTo(6.5, 5)
      ..cubicTo(9, 5, 11, 7, 11, 9.5)
      ..lineTo(11, 17)
      ..arcToPoint(const Offset(9, 19), radius: const Radius.circular(2)),
    Path()
      ..moveTo(6, 10)
      ..lineTo(7, 10),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Mailbox flag swings up';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(15, 9);
    canvas.rotate(-1.25 * pulse);
    canvas.translate(-15, -9);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
