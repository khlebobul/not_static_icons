import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareStackIcon extends DrawIconBase {
  const SquareStackIcon({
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
      ..moveTo(4, 10)
      ..cubicTo(2.9, 10, 2, 9.1, 2, 8)
      ..lineTo(2, 4)
      ..cubicTo(2, 2.9, 2.9, 2, 4, 2)
      ..lineTo(8, 2)
      ..cubicTo(9.1, 2, 10, 2.9, 10, 4),
    Path()
      ..moveTo(10, 16)
      ..cubicTo(8.9, 16, 8, 15.1, 8, 14)
      ..lineTo(8, 10)
      ..cubicTo(8, 8.9, 8.9, 8, 10, 8)
      ..lineTo(14, 8)
      ..cubicTo(15.1, 8, 16, 8.9, 16, 10),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(14, 14, 8, 8), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Layers converge';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(-1.5 * pulse, -1.5 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
