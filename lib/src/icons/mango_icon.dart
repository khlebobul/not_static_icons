import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MangoIcon extends DrawIconBase {
  const MangoIcon({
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
      ..moveTo(17, 6)
      ..lineTo(20, 3),
    Path()
      ..moveTo(7, 22)
      ..arcToPoint(const Offset(4.38, 14.977), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(5, 13.383),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 10)
      ..arcToPoint(const Offset(21, 10),
          radius: const Radius.circular(8), largeArc: true)
      ..arcToPoint(const Offset(9, 22), radius: const Radius.circular(12))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Mango sways on the stem';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - .07 * wave.abs());
    canvas.rotate(0.19 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
