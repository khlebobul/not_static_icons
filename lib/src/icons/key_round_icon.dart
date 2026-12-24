import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class KeyRoundIcon extends DrawIconBase {
  const KeyRoundIcon({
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
      ..moveTo(2.586, 17.414)
      ..arcToPoint(const Offset(2, 18.828),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 21)
      ..arcToPoint(const Offset(3, 22),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6, 22)
      ..arcToPoint(const Offset(7, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(7, 20)
      ..arcToPoint(const Offset(8, 19), radius: const Radius.circular(1))
      ..lineTo(9, 19)
      ..arcToPoint(const Offset(10, 18),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(10, 17)
      ..arcToPoint(const Offset(11, 16), radius: const Radius.circular(1))
      ..lineTo(11.172, 16)
      ..arcToPoint(const Offset(12.586, 15.414),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(13.4, 14.6)
      ..arcToPoint(const Offset(9.4, 10.6),
          radius: const Radius.circular(6.5), largeArc: true, clockwise: false)
      ..close(),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(16.5, 7.5), radius: 0.5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Key turns gently in the lock';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.1 * pulse);
    canvas.rotate(0.12 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint..style = PaintingStyle.fill);
    paint.style = PaintingStyle.stroke;
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
