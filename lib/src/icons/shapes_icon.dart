import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShapesIcon extends DrawIconBase {
  const ShapesIcon({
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
      ..moveTo(8.3, 10)
      ..arcToPoint(const Offset(7.674, 8.921),
          radius: const Radius.circular(0.7))
      ..lineTo(11.4, 3)
      ..arcToPoint(const Offset(12.598, 2.957),
          radius: const Radius.circular(0.7))
      ..lineTo(16.3, 8.9)
      ..arcToPoint(const Offset(15.728, 10), radius: const Radius.circular(0.7))
      ..close(),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 14, 7, 7), const Radius.circular(1))),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(17.5, 17.5), radius: 3.5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Triangle drops';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 1.5 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
