import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RectangleVerticalArrowDownIcon extends DrawIconBase {
  const RectangleVerticalArrowDownIcon({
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
          const Rect.fromLTWH(5, 2, 14, 20), const Radius.circular(2))),
    Path()
      ..moveTo(12, 15)
      ..lineTo(12, 9),
    Path()
      ..moveTo(15, 12)
      ..lineTo(12, 15)
      ..lineTo(9, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow drops';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(0, 3 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
