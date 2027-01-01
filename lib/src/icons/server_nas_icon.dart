import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ServerNasIcon extends DrawIconBase {
  const ServerNasIcon({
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
      ..moveTo(10, 16)
      ..lineTo(10, 8),
    Path()
      ..moveTo(14, 16)
      ..lineTo(14, 8),
    Path()
      ..moveTo(18, 16)
      ..lineTo(18, 8),
    Path()
      ..moveTo(6, 12)
      ..lineTo(6.01, 12),
    Path()
      ..moveTo(6, 16)
      ..lineTo(6.01, 16),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 4, 20, 16), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Drive lights blink';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[5], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.88 * pulse));
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
  }
}
