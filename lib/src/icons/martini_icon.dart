import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MartiniIcon extends DrawIconBase {
  const MartiniIcon({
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
      ..lineTo(4.207, 4.207)
      ..arcToPoint(const Offset(4.707, 3), radius: const Radius.circular(0.707))
      ..lineTo(19.293, 3)
      ..arcToPoint(const Offset(19.793, 4.207),
          radius: const Radius.circular(0.707))
      ..close(),
    Path()
      ..moveTo(12, 12)
      ..lineTo(12, 22),
    Path()
      ..moveTo(7, 22)
      ..lineTo(17, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Glass tilts for a toast';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - .07 * wave.abs());
    canvas.rotate(0.2 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
