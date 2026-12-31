import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RabbitIcon extends DrawIconBase {
  const RabbitIcon({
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
      ..moveTo(13, 16)
      ..arcToPoint(const Offset(15.24, 21), radius: const Radius.circular(3)),
    Path()
      ..moveTo(18, 12)
      ..lineTo(18.01, 12),
    Path()
      ..moveTo(18, 21)
      ..lineTo(10, 21)
      ..arcToPoint(const Offset(6, 17), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(13, 10), radius: const Radius.circular(7))
      ..lineTo(13.2, 10)
      ..lineTo(9.6, 6.4)
      ..arcToPoint(const Offset(12.4, 3.6),
          radius: const Radius.circular(1), largeArc: true)
      ..lineTo(15.8, 7)
      ..lineTo(16, 7)
      ..cubicTo(19.3, 7, 22, 9.7, 22, 13)
      ..lineTo(22, 14)
      ..arcToPoint(const Offset(20, 16), radius: const Radius.circular(2))
      ..lineTo(19, 16)
      ..arcToPoint(const Offset(16, 19),
          radius: const Radius.circular(3), clockwise: false),
    Path()
      ..moveTo(20, 8.54)
      ..lineTo(20, 4)
      ..arcToPoint(const Offset(16, 4),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(16, 7),
    Path()
      ..moveTo(7.612, 12.524)
      ..arcToPoint(const Offset(6.012, 16.824),
          radius: const Radius.circular(3), largeArc: true, clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Rabbit crouches before a hop';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 21);
    canvas.scale(1, 1 - 0.18 * pulse);
    canvas.translate(-12, -21);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
