import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HexagonIcon extends DrawIconBase {
  const HexagonIcon({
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
      ..moveTo(21, 16)
      ..lineTo(21, 8)
      ..arcToPoint(const Offset(20, 6.27),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(13, 2.27)
      ..arcToPoint(const Offset(11, 2.27),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 6.27)
      ..arcToPoint(const Offset(3, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 16)
      ..arcToPoint(const Offset(4, 17.73),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(11, 21.73)
      ..arcToPoint(const Offset(13, 21.73),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 17.73)
      ..arcToPoint(const Offset(21, 16),
          radius: const Radius.circular(2), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hexagon turns around its center';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(1.05 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
