import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class InfinityIcon extends DrawIconBase {
  const InfinityIcon({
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
      ..moveTo(6, 16)
      ..cubicTo(11, 16, 13, 8, 18, 8)
      ..arcToPoint(const Offset(18, 16), radius: const Radius.circular(4))
      ..cubicTo(13, 16, 11, 8, 6, 8)
      ..arcToPoint(const Offset(6, 16),
          radius: const Radius.circular(4), largeArc: true, clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Infinity loop rocks around its crossing';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.32 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
