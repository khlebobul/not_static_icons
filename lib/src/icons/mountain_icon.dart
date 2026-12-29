import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MountainIcon extends DrawIconBase {
  const MountainIcon({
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
      ..moveTo(9.895, 2.553)
      ..arcToPoint(const Offset(8.118, 2.532),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(8.057, 2.667)
      ..lineTo(2.057, 19.667)
      ..arcToPoint(const Offset(3, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(21, 21)
      ..arcToPoint(const Offset(21.942, 19.664),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16.942, 5.664)
      ..arcToPoint(const Offset(15.225, 5.368),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14.017, 7.361)
      ..arcToPoint(const Offset(12.265, 7.294),
          radius: const Radius.circular(1))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Peaks settle toward the base';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 21);
    canvas.scale(1, 1 - 0.17 * pulse);
    canvas.translate(0, -21);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
