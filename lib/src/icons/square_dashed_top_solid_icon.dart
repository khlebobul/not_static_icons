import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareDashedTopSolidIcon extends DrawIconBase {
  const SquareDashedTopSolidIcon({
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
      ..moveTo(14, 21)
      ..lineTo(15, 21),
    Path()
      ..moveTo(21, 14)
      ..lineTo(21, 15),
    Path()
      ..moveTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2)),
    Path()
      ..moveTo(21, 9)
      ..lineTo(21, 10),
    Path()
      ..moveTo(3, 14)
      ..lineTo(3, 15),
    Path()
      ..moveTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2)),
    Path()
      ..moveTo(3, 9)
      ..lineTo(3, 10),
    Path()
      ..moveTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2)),
    Path()
      ..moveTo(9, 21)
      ..lineTo(10, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Dashed frame contracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.15 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
