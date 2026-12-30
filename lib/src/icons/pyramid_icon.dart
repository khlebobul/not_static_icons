import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PyramidIcon extends DrawIconBase {
  const PyramidIcon({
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
      ..moveTo(2.5, 16.88)
      ..arcToPoint(const Offset(2.18, 15.45), radius: const Radius.circular(1))
      ..lineTo(11.18, 2.43)
      ..arcToPoint(const Offset(12.82, 2.43), radius: const Radius.circular(1))
      ..lineTo(21.82, 15.44)
      ..arcToPoint(const Offset(21.5, 16.88), radius: const Radius.circular(1))
      ..lineTo(12.99, 21.74)
      ..arcToPoint(const Offset(11.01, 21.74), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pyramid narrows';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.22 * pulse, 1);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
