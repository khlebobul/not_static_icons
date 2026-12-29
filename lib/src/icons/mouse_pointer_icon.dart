import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MousePointerIcon extends DrawIconBase {
  const MousePointerIcon({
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
      ..moveTo(12.79, 14.52)
      ..arcToPoint(const Offset(14.52, 12.79), radius: const Radius.circular(3))
      ..lineTo(19.5, 10.87)
      ..arcToPoint(const Offset(19.37, 9.07),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(4.37, 3.07)
      ..arcToPoint(const Offset(3.07, 4.37),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9.07, 19.37)
      ..arcToPoint(const Offset(10.93, 19.36),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(13.47, 13.47)
      ..lineTo(21, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pointer moves toward its tip';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(-1.3 * pulse, -1.3 * pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
