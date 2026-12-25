import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LayoutPanelTopIcon extends DrawIconBase {
  const LayoutPanelTopIcon({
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
          const Rect.fromLTWH(3, 3, 18, 7), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 14, 7, 7), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(14, 14, 7, 7), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Header retracts upward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 3);
    canvas.scale(1, 1 - 0.4 * pulse);
    canvas.translate(0, -3);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
