import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NutIcon extends DrawIconBase {
  const NutIcon({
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
      ..moveTo(16.847, 5.847)
      ..lineTo(20, 9)
      ..arcToPoint(const Offset(21.551, 16.516),
          radius: const Radius.circular(7.23))
      ..cubicTo(21.241, 17.352, 21, 17.932, 21, 19)
      ..lineTo(21, 20)
      ..arcToPoint(const Offset(20, 21), radius: const Radius.circular(1))
      ..lineTo(19, 21)
      ..cubicTo(17.931, 21, 17.352, 21.242, 16.515, 21.552)
      ..arcToPoint(const Offset(9.002, 20), radius: const Radius.circular(7.2))
      ..lineTo(5.847, 16.847),
    Path()
      ..moveTo(18.21, 5.43)
      ..cubicTo(16.5, 6.12, 13.14, 6.5, 11.5, 6.5)
      ..cubicTo(11.96, 7.88, 12.41, 9.24, 12.11, 11.38)
      ..arcToPoint(const Offset(11.38, 12.12),
          radius: const Radius.circular(0.88))
      ..cubicTo(9.6, 12.4, 7.84, 11.95, 6.5, 11.5)
      ..cubicTo(6.5, 13.14, 6.12, 16.5, 5.43, 18.21)
      ..cubicTo(5.22, 18.73, 4.61, 18.76, 4.26, 18.33)
      ..arcToPoint(const Offset(18.33, 4.26), radius: const Radius.circular(10))
      ..cubicTo(18.76, 4.61, 18.73, 5.23, 18.21, 5.43),
    Path()
      ..moveTo(4.93, 4.93)
      ..lineTo(3, 3)
      ..arcToPoint(const Offset(3, 2), radius: const Radius.circular(0.7)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Nut rocks back and forth';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.09 * wave.abs());
    canvas.rotate(0.14 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
