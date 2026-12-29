import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MarginVerticalIcon extends DrawIconBase {
  const MarginVerticalIcon({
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
          const Rect.fromLTWH(9, 9, 6, 6), const Radius.circular(1))),
    Path()
      ..moveTo(3, 21)
      ..lineTo(21, 21),
    Path()
      ..moveTo(3, 3)
      ..lineTo(21, 3),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Margin guides move toward the content';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(0, 12);
    canvas.scale(1, 1 - 0.18 * pulse);
    canvas.translate(0, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
