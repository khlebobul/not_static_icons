import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SplitIcon extends DrawIconBase {
  const SplitIcon({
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
      ..moveTo(16, 3)
      ..lineTo(21, 3)
      ..lineTo(21, 8),
    Path()
      ..moveTo(8, 3)
      ..lineTo(3, 3)
      ..lineTo(3, 8),
    Path()
      ..moveTo(12, 22)
      ..lineTo(12, 13.7)
      ..arcToPoint(const Offset(10.828, 10.828),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(3, 3),
    Path()
      ..moveTo(15, 9)
      ..lineTo(21, 3),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Branches converge';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.24 * pulse, 1);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
