import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LensConvexIcon extends DrawIconBase {
  const LensConvexIcon({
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
      ..moveTo(13.433, 2)
      ..arcToPoint(const Offset(14.257, 2.448),
          radius: const Radius.circular(1))
      ..arcToPoint(const Offset(14.257, 21.552),
          radius: const Radius.circular(18))
      ..arcToPoint(const Offset(13.433, 22), radius: const Radius.circular(1))
      ..lineTo(10.567, 22)
      ..arcToPoint(const Offset(9.743, 21.552),
          radius: const Radius.circular(1))
      ..arcToPoint(const Offset(9.743, 2.448),
          radius: const Radius.circular(18))
      ..arcToPoint(const Offset(10.567, 2), radius: const Radius.circular(1))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lens widens to magnify';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 + .3 * pulse, 1);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
