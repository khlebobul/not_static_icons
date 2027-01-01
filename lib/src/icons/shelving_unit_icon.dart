import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShelvingUnitIcon extends DrawIconBase {
  const ShelvingUnitIcon({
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
      ..lineTo(12, 9)
      ..arcToPoint(const Offset(11, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9, 8)
      ..arcToPoint(const Offset(8, 9),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(8, 12),
    Path()
      ..moveTo(16, 20)
      ..lineTo(16, 17)
      ..arcToPoint(const Offset(15, 16),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(13, 16)
      ..arcToPoint(const Offset(12, 17),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(12, 20),
    Path()
      ..moveTo(20, 22)
      ..lineTo(20, 2),
    Path()
      ..moveTo(4, 12)
      ..lineTo(20, 12),
    Path()
      ..moveTo(4, 20)
      ..lineTo(20, 20),
    Path()
      ..moveTo(4, 2)
      ..lineTo(4, 22),
    Path()
      ..moveTo(4, 4)
      ..lineTo(20, 4),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Shelves compress';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 22.0);
    canvas.scale(1, 1 - 0.14 * pulse);
    canvas.translate(-12.0, -22.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
