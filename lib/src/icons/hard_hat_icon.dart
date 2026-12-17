import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HardHatIcon extends DrawIconBase {
  const HardHatIcon({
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
      ..moveTo(10, 10)
      ..lineTo(10, 5)
      ..arcToPoint(const Offset(11, 4), radius: const Radius.circular(1))
      ..lineTo(13, 4)
      ..arcToPoint(const Offset(14, 5), radius: const Radius.circular(1))
      ..lineTo(14, 10),
    Path()
      ..moveTo(14, 6)
      ..arcToPoint(const Offset(20, 12), radius: const Radius.circular(6))
      ..lineTo(20, 15),
    Path()
      ..moveTo(4, 15)
      ..lineTo(4, 12)
      ..arcToPoint(const Offset(10, 6), radius: const Radius.circular(6)),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 15, 20, 4), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Helmet bobs upward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, -2 * pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
