import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PentagonIcon extends DrawIconBase {
  const PentagonIcon({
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
      ..moveTo(10.83, 2.38)
      ..arcToPoint(const Offset(13.17, 2.38), radius: const Radius.circular(2))
      ..lineTo(21.17, 8.12)
      ..arcToPoint(const Offset(21.9, 10.37), radius: const Radius.circular(2))
      ..lineTo(18.86, 19.63)
      ..arcToPoint(const Offset(16.96, 21), radius: const Radius.circular(2))
      ..lineTo(7.04, 21)
      ..arcToPoint(const Offset(5.14, 19.63), radius: const Radius.circular(2))
      ..lineTo(2.1, 10.37)
      ..arcToPoint(const Offset(2.83, 8.12), radius: const Radius.circular(2))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Polygon turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.22 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
