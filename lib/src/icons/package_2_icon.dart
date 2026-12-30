import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Package2Icon extends DrawIconBase {
  const Package2Icon({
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
      ..moveTo(12, 3)
      ..lineTo(12, 9),
    Path()
      ..moveTo(16.76, 3)
      ..arcToPoint(const Offset(18.56, 4.1), radius: const Radius.circular(2))
      ..lineTo(20.79, 8.579)
      ..arcToPoint(const Offset(21, 9.47), radius: const Radius.circular(2))
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 9.472)
      ..arcToPoint(const Offset(3.211, 8.578), radius: const Radius.circular(2))
      ..lineTo(5.45, 4.1)
      ..arcToPoint(const Offset(7.24, 3), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(3.054, 9.013)
      ..lineTo(20.947, 9.013),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Box compresses vertically';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 22);
    canvas.scale(1, 1 - 0.13 * pulse);
    canvas.translate(-12, -22);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
