import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NavigationVerticalIcon extends DrawIconBase {
  const NavigationVerticalIcon({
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
      ..moveTo(5.43, 20.9)
      ..arcToPoint(const Offset(4.07, 19.62), radius: const Radius.circular(1))
      ..lineTo(11.07, 2.62)
      ..arcToPoint(const Offset(12.92, 2.62), radius: const Radius.circular(1))
      ..lineTo(19.92, 19.62)
      ..arcToPoint(const Offset(18.57, 20.9), radius: const Radius.circular(1))
      ..lineTo(13.29, 18.4)
      ..arcToPoint(const Offset(10.71, 18.4),
          radius: const Radius.circular(3), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow points upward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, -0.5 * pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
