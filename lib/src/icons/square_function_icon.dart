import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareFunctionIcon extends DrawIconBase {
  const SquareFunctionIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
    Path()
      ..moveTo(9, 17)
      ..cubicTo(11, 17, 11.8, 16, 11.8, 14.2)
      ..lineTo(11.8, 10)
      ..cubicTo(11.8, 8, 12.8, 6.7, 15, 7),
    Path()
      ..moveTo(9, 11.2)
      ..lineTo(14.7, 11.2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Function leans';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(0, 12);
    canvas.skew(-0.21 * pulse, 0);
    canvas.translate(0, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
