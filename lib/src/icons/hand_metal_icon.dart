import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HandMetalIcon extends DrawIconBase {
  const HandMetalIcon({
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
      ..moveTo(18, 12.5)
      ..lineTo(18, 10)
      ..arcToPoint(const Offset(16, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(14, 10),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14, 11.4),
    Path()
      ..moveTo(14, 11)
      ..lineTo(14, 9)
      ..arcToPoint(const Offset(10, 9),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(10, 11),
    Path()
      ..moveTo(10, 10.5)
      ..lineTo(10, 5)
      ..arcToPoint(const Offset(6, 5),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(6, 14),
    Path()
      ..moveTo(7, 15)
      ..lineTo(5.24, 13.24)
      ..arcToPoint(const Offset(2.41, 16.06),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6.01, 19.66)
      ..cubicTo(7.5, 21.14, 9.2, 22, 12, 22)
      ..lineTo(14, 22)
      ..arcToPoint(const Offset(22, 14),
          radius: const Radius.circular(8), clockwise: false)
      ..lineTo(22, 7)
      ..arcToPoint(const Offset(18, 7),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(18, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Horns rock side to side';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 18);
    canvas.rotate(.12 * wave);
    canvas.translate(-12, -18);
    canvas.translate(12, 12);
    canvas.scale(1 - .08 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
