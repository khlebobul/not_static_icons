import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ServerIcon extends DrawIconBase {
  const ServerIcon({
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
          const Rect.fromLTWH(2, 2, 20, 8), const Radius.circular(2))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 14, 20, 8), const Radius.circular(2))),
    Path()
      ..moveTo(6, 6)
      ..lineTo(6.01, 6),
    Path()
      ..moveTo(6, 18)
      ..lineTo(6.01, 18),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Status lights blink';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.88 * pulse));
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
  }
}
