import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SwordIcon extends DrawIconBase {
  const SwordIcon({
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
      ..moveTo(11, 19)
      ..lineTo(5, 13),
    Path()
      ..moveTo(5, 21)
      ..lineTo(3, 19),
    Path()
      ..moveTo(8, 16)
      ..lineTo(4, 20),
    Path()
      ..moveTo(9.5, 17.5)
      ..lineTo(20.414, 6.586)
      ..arcToPoint(const Offset(21, 5.172),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 3)
      ..lineTo(18.828, 3)
      ..arcToPoint(const Offset(17.414, 3.586),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6.5, 14.5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Blade thrusts forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(21.0, 3.0);
    canvas.scale(1 - 0.18 * pulse);
    canvas.translate(-21.0, -3.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
