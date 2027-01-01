import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SandwichIcon extends DrawIconBase {
  const SandwichIcon({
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
      ..moveTo(2.37, 11.223)
      ..lineTo(10.742, 4.446)
      ..arcToPoint(const Offset(13.258, 4.446),
          radius: const Radius.circular(2))
      ..lineTo(21.629, 11.223),
    Path()
      ..moveTo(21, 15)
      ..arcToPoint(const Offset(22, 16), radius: const Radius.circular(1))
      ..lineTo(22, 18)
      ..arcToPoint(const Offset(21, 19), radius: const Radius.circular(1))
      ..lineTo(15.75, 19),
    Path()
      ..moveTo(3, 15)
      ..arcToPoint(const Offset(2, 16),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(2, 18)
      ..arcToPoint(const Offset(3, 19),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(12, 19),
    Path()
      ..moveTo(6.67, 15)
      ..lineTo(12.8, 19.6)
      ..arcToPoint(const Offset(15.6, 19.2),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18.75, 15),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 11, 20, 4), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sandwich compresses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 21.0);
    canvas.scale(1, 1 - 0.2 * pulse);
    canvas.translate(-12.0, -21.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
