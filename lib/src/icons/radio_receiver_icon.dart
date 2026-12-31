import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RadioReceiverIcon extends DrawIconBase {
  const RadioReceiverIcon({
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
      ..moveTo(5, 16)
      ..lineTo(5, 18),
    Path()
      ..moveTo(19, 16)
      ..lineTo(19, 18),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 8, 20, 8), const Radius.circular(2))),
    Path()
      ..moveTo(18, 12)
      ..lineTo(18.01, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Status light blinks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.85 * pulse));
    canvas.drawPath(_paths[3], paint);
  }
}
