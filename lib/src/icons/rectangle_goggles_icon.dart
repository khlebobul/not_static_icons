import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RectangleGogglesIcon extends DrawIconBase {
  const RectangleGogglesIcon({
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
      ..moveTo(20, 6)
      ..arcToPoint(const Offset(22, 8), radius: const Radius.circular(2))
      ..lineTo(22, 16)
      ..arcToPoint(const Offset(20, 18), radius: const Radius.circular(2))
      ..lineTo(16, 18)
      ..arcToPoint(const Offset(14.4, 17.2), radius: const Radius.circular(2))
      ..lineTo(12.8, 15.07)
      ..arcToPoint(const Offset(11.2, 15.07),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9.6, 17.2)
      ..arcToPoint(const Offset(8, 18), radius: const Radius.circular(2))
      ..lineTo(4, 18)
      ..arcToPoint(const Offset(2, 16), radius: const Radius.circular(2))
      ..lineTo(2, 8)
      ..arcToPoint(const Offset(4, 6), radius: const Radius.circular(2))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Goggles dip';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 2 * pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
