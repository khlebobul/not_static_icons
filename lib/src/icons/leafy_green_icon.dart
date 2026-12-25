import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LeafyGreenIcon extends DrawIconBase {
  const LeafyGreenIcon({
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
      ..moveTo(2, 22)
      ..cubicTo(3.25, 21.013, 4.27, 20.025, 5.9, 19.8)
      ..arcToPoint(const Offset(9.7, 21.3), radius: const Radius.circular(5.56))
      ..arcToPoint(const Offset(15.887, 18.947),
          radius: const Radius.circular(4), clockwise: false)
      ..arcToPoint(const Offset(19.577, 13.831),
          radius: const Radius.circular(3.5), clockwise: false)
      ..arcToPoint(const Offset(20.95, 8),
          radius: const Radius.circular(3.5), clockwise: false)
      ..arcToPoint(const Offset(16, 3.05),
          radius: const Radius.circular(3.5), largeArc: true, clockwise: false)
      ..arcToPoint(const Offset(10.169, 4.423),
          radius: const Radius.circular(3.5), clockwise: false)
      ..arcToPoint(const Offset(5.053, 8.113),
          radius: const Radius.circular(3.5), clockwise: false)
      ..arcToPoint(const Offset(2.705, 14.268),
          radius: const Radius.circular(4), clockwise: false)
      ..cubicTo(3.499, 15.42, 4.409, 16.712, 4.2, 18.1)
      ..cubicTo(3.926, 19.743, 3.014, 20.732, 2, 22),
    Path()
      ..moveTo(2, 22)
      ..lineTo(17, 7),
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
