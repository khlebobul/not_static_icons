import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LampIcon extends DrawIconBase {
  const LampIcon({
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
      ..moveTo(12, 12)
      ..lineTo(12, 18),
    Path()
      ..moveTo(4.077, 10.615)
      ..arcToPoint(const Offset(5, 12),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(19, 12)
      ..arcToPoint(const Offset(19.923, 10.615),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16.846, 3.231)
      ..arcToPoint(const Offset(15, 2),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(9, 2)
      ..arcToPoint(const Offset(7.154, 3.23),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(8, 20)
      ..arcToPoint(const Offset(10, 18), radius: const Radius.circular(2))
      ..lineTo(14, 18)
      ..arcToPoint(const Offset(16, 20), radius: const Radius.circular(2))
      ..lineTo(16, 21)
      ..arcToPoint(const Offset(15, 22), radius: const Radius.circular(1))
      ..lineTo(9, 22)
      ..arcToPoint(const Offset(8, 21), radius: const Radius.circular(1))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lampshade swings from side to side';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.12 * wave);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
