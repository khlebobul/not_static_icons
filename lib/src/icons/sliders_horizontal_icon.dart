import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SlidersHorizontalIcon extends DrawIconBase {
  const SlidersHorizontalIcon({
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
      ..moveTo(10, 5)
      ..lineTo(3, 5),
    Path()
      ..moveTo(12, 19)
      ..lineTo(3, 19),
    Path()
      ..moveTo(14, 3)
      ..lineTo(14, 7),
    Path()
      ..moveTo(16, 17)
      ..lineTo(16, 21),
    Path()
      ..moveTo(21, 12)
      ..lineTo(12, 12),
    Path()
      ..moveTo(21, 19)
      ..lineTo(16, 19),
    Path()
      ..moveTo(21, 5)
      ..lineTo(14, 5),
    Path()
      ..moveTo(8, 10)
      ..lineTo(8, 14),
    Path()
      ..moveTo(8, 12)
      ..lineTo(3, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sliders compress';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.18 * pulse, 1);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
