import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LayoutListIcon extends DrawIconBase {
  const LayoutListIcon({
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
          const Rect.fromLTWH(3, 3, 7, 7), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 14, 7, 7), const Radius.circular(1))),
    Path()
      ..moveTo(14, 4)
      ..lineTo(21, 4),
    Path()
      ..moveTo(14, 9)
      ..lineTo(21, 9),
    Path()
      ..moveTo(14, 15)
      ..lineTo(21, 15),
    Path()
      ..moveTo(14, 20)
      ..lineTo(21, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Text lines shorten beside the tiles';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(14, 0);
    canvas.scale(1 - 0.4 * pulse, 1);
    canvas.translate(-14, 0);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
