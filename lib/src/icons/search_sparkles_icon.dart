import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SearchSparklesIcon extends DrawIconBase {
  const SearchSparklesIcon({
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
      ..moveTo(14, 3)
      ..lineTo(16, 3),
    Path()
      ..moveTo(15, 2)
      ..lineTo(15, 4),
    Path()
      ..moveTo(18.419, 14)
      ..arcToPoint(const Offset(10, 3.062),
          radius: const Radius.circular(8), largeArc: true),
    Path()
      ..moveTo(19, 6)
      ..lineTo(19, 10),
    Path()
      ..moveTo(21, 21)
      ..lineTo(16.66, 16.66),
    Path()
      ..moveTo(21, 8)
      ..lineTo(17, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sparks blink';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.8 * pulse));
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
  }
}
