import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShirtIcon extends DrawIconBase {
  const ShirtIcon({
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
      ..moveTo(20.38, 3.46)
      ..lineTo(16, 2)
      ..arcToPoint(const Offset(8, 2), radius: const Radius.circular(4))
      ..lineTo(3.62, 3.46)
      ..arcToPoint(const Offset(2.28, 5.69),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2.86, 9.16)
      ..arcToPoint(const Offset(3.85, 10),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6, 10)
      ..lineTo(6, 20)
      ..cubicTo(6, 21.1, 6.9, 22, 8, 22)
      ..lineTo(16, 22)
      ..arcToPoint(const Offset(18, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 10)
      ..lineTo(20.15, 10)
      ..arcToPoint(const Offset(21.14, 9.16),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(21.72, 5.69)
      ..arcToPoint(const Offset(20.38, 3.46),
          radius: const Radius.circular(2), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Shirt folds inward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.13 * pulse, 1);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
