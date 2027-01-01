import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ServerOffIcon extends DrawIconBase {
  const ServerOffIcon({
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
      ..moveTo(7, 2)
      ..lineTo(20, 2)
      ..arcToPoint(const Offset(22, 4), radius: const Radius.circular(2))
      ..lineTo(22, 8)
      ..arcToPoint(const Offset(20, 10), radius: const Radius.circular(2))
      ..lineTo(15, 10),
    Path()
      ..moveTo(10, 10)
      ..lineTo(2.5, 2.5)
      ..cubicTo(2, 2, 2, 2.5, 2, 5)
      ..lineTo(2, 8)
      ..arcToPoint(const Offset(4, 10),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(22, 17)
      ..lineTo(22, 16)
      ..arcToPoint(const Offset(20, 14),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 14),
    Path()
      ..moveTo(4, 14)
      ..arcToPoint(const Offset(2, 16),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 20)
      ..arcToPoint(const Offset(4, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20.5, 22)
      ..lineTo(21.5, 21.5)
      ..lineTo(22, 22)
      ..lineTo(14, 14)
      ..close(),
    Path()
      ..moveTo(6, 18)
      ..lineTo(6.01, 18),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
