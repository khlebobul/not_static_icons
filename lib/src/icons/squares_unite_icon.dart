import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquaresUniteIcon extends DrawIconBase {
  const SquaresUniteIcon({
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
      ..moveTo(4, 16)
      ..arcToPoint(const Offset(2, 14), radius: const Radius.circular(2))
      ..lineTo(2, 4)
      ..arcToPoint(const Offset(4, 2), radius: const Radius.circular(2))
      ..lineTo(14, 2)
      ..arcToPoint(const Offset(16, 4), radius: const Radius.circular(2))
      ..lineTo(16, 7)
      ..arcToPoint(const Offset(17, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(20, 8)
      ..arcToPoint(const Offset(22, 10), radius: const Radius.circular(2))
      ..lineTo(22, 20)
      ..arcToPoint(const Offset(20, 22), radius: const Radius.circular(2))
      ..lineTo(10, 22)
      ..arcToPoint(const Offset(8, 20), radius: const Radius.circular(2))
      ..lineTo(8, 17)
      ..arcToPoint(const Offset(7, 16),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Combined shape contracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.19 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
