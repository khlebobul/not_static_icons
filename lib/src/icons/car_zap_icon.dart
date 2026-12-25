import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CarZapIcon extends DrawIconBase {
  const CarZapIcon({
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
      ..moveTo(13, 2)
      ..lineTo(10, 7)
      ..lineTo(14, 7)
      ..lineTo(11, 12),
    Path()
      ..moveTo(19, 17)
      ..lineTo(21, 17)
      ..arcToPoint(const Offset(22, 16),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(22, 13)
      ..arcToPoint(const Offset(20.5, 11.1),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(16.761, 10.173),
          radius: const Radius.circular(97), clockwise: false),
    Path()
      ..moveTo(6, 7)
      ..lineTo(5, 7)
      ..cubicTo(4.4, 7, 3.9, 7.4, 3.6, 7.9)
      ..lineTo(2.2, 10.8)
      ..arcToPoint(const Offset(2, 12),
          radius: const Radius.circular(3.7), clockwise: false)
      ..lineTo(2, 16)
      ..arcToPoint(const Offset(3, 17),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(5, 17),
    Path()
      ..moveTo(9, 17)
      ..lineTo(15, 17),
    Path()..addOval(Rect.fromCircle(center: const Offset(17, 17), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(7, 17), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lightning bolt strikes downward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(0, 1.7 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
