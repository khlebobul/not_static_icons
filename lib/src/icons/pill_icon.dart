import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PillIcon extends DrawIconBase {
  const PillIcon({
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
      ..moveTo(10.5, 20.5)
      ..lineTo(20.5, 10.5)
      ..arcToPoint(const Offset(13.5, 3.5),
          radius: const Radius.circular(4.95), largeArc: true, clockwise: false)
      ..lineTo(3.5, 13.5)
      ..arcToPoint(const Offset(10.5, 20.5),
          radius: const Radius.circular(4.95),
          largeArc: true,
          clockwise: false),
    Path()
      ..moveTo(8.5, 8.5)
      ..lineTo(15.5, 15.5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Capsule rocks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.08 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
