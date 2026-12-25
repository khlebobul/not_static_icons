import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LayoutDashboardIcon extends DrawIconBase {
  const LayoutDashboardIcon({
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
          const Rect.fromLTWH(3, 3, 7, 9), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(14, 3, 7, 5), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(14, 12, 7, 9), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 16, 7, 5), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription =>
      'Tall panels contract toward opposite corners';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, 3);
    canvas.scale(1, 1 - 0.38 * pulse);
    canvas.translate(0, -3);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, 21);
    canvas.scale(1, 1 - 0.38 * pulse);
    canvas.translate(0, -21);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
