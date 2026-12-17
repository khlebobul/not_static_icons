import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HandIcon extends DrawIconBase {
  const HandIcon({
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
      ..moveTo(18, 11)
      ..lineTo(18, 6)
      ..arcToPoint(const Offset(16, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(14, 6),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(14, 10)
      ..lineTo(14, 4)
      ..arcToPoint(const Offset(12, 2),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(10, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10, 6),
    Path()
      ..moveTo(10, 10.5)
      ..lineTo(10, 6)
      ..arcToPoint(const Offset(8, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(6, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 14),
    Path()
      ..moveTo(18, 8)
      ..arcToPoint(const Offset(22, 8),
          radius: const Radius.circular(2), largeArc: true)
      ..lineTo(22, 14)
      ..arcToPoint(const Offset(14, 22), radius: const Radius.circular(8))
      ..lineTo(12, 22)
      ..cubicTo(9.2, 22, 7.5, 21.14, 6.01, 19.66)
      ..lineTo(2.41, 16.06)
      ..arcToPoint(const Offset(5.24, 13.24), radius: const Radius.circular(2))
      ..lineTo(7, 15),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hand waves from the wrist';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 20);
    canvas.rotate(.12 * wave);
    canvas.translate(-12, -20);
    canvas.translate(12, 12);
    canvas.scale(1 - .08 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
