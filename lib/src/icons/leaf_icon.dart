import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LeafIcon extends DrawIconBase {
  const LeafIcon({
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
      ..moveTo(11, 20)
      ..arcToPoint(const Offset(21, 10),
          radius: const Radius.circular(10), clockwise: false)
      ..arcToPoint(const Offset(19.96, 2.719),
          radius: const Radius.circular(25.9), clockwise: false)
      ..arcToPoint(const Offset(18.205, 2.394),
          radius: const Radius.circular(1), clockwise: false)
      ..cubicTo(15.833, 5.5, 13, 5.5, 9.8, 6.1)
      ..arcToPoint(const Offset(11, 20),
          radius: const Radius.circular(7), clockwise: false),
    Path()
      ..moveTo(2, 21)
      ..arcToPoint(const Offset(4.911, 16.456),
          radius: const Radius.circular(5))
      ..cubicTo(7.613, 15.212, 8.351, 15.24, 11, 13),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Leaf sways in the breeze';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.1 * wave.abs());
    canvas.rotate(0.14 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
