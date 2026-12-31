import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RatioIcon extends DrawIconBase {
  const RatioIcon({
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
          const Rect.fromLTWH(6, 2, 12, 20), const Radius.circular(2))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 6, 20, 12), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Portrait frame narrows';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.3 * pulse, 1);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
