import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SignalZeroIcon extends DrawIconBase {
  const SignalZeroIcon({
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
      ..moveTo(2, 20)
      ..lineTo(2.01, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Signal blinks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.88 * pulse));
    drawIconPaths(canvas, paint, _paths);
  }
}
