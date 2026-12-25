import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LensConcaveIcon extends DrawIconBase {
  const LensConcaveIcon({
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
      ..moveTo(7, 2)
      ..arcToPoint(const Offset(6.2, 3.6),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(6.2, 20.4), radius: const Radius.circular(14))
      ..arcToPoint(const Offset(7, 22),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(17, 22)
      ..arcToPoint(const Offset(17.8, 20.4),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(17.8, 3.6), radius: const Radius.circular(14))
      ..arcToPoint(const Offset(17, 2),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lens narrows at its center';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 0);
    canvas.scale(1 - 0.3 * pulse, 1);
    canvas.translate(-12, 0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
