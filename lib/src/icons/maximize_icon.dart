import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MaximizeIcon extends DrawIconBase {
  const MaximizeIcon({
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
      ..moveTo(8, 3)
      ..lineTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 8),
    Path()
      ..moveTo(21, 8)
      ..lineTo(21, 5)
      ..arcToPoint(const Offset(19, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16, 3),
    Path()
      ..moveTo(3, 16)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 21),
    Path()
      ..moveTo(16, 21)
      ..lineTo(19, 21)
      ..arcToPoint(const Offset(21, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Corners spread outward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 + 0.13 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
