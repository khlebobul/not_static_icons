import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PcCaseIcon extends DrawIconBase {
  const PcCaseIcon({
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
      ..moveTo(15, 14)
      ..lineTo(15.01, 14),
    Path()
      ..moveTo(9, 6)
      ..lineTo(15, 6),
    Path()
      ..moveTo(9, 10)
      ..lineTo(15, 10),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Status light blinks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.88 * pulse));
    canvas.drawPath(_paths[1], paint);
  }
}
