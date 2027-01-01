import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SeparatorHorizontalIcon extends DrawIconBase {
  const SeparatorHorizontalIcon({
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
      ..moveTo(16, 16)
      ..lineTo(12, 20)
      ..lineTo(8, 16),
    Path()
      ..moveTo(3, 12)
      ..lineTo(21, 12),
    Path()
      ..moveTo(8, 8)
      ..lineTo(12, 4)
      ..lineTo(16, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrows converge';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1, 1 - 0.25 * pulse);
    canvas.translate(-12.0, -12.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
