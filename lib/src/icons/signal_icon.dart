import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SignalIcon extends DrawIconBase {
  const SignalIcon({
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
    Path()
      ..moveTo(7, 20)
      ..lineTo(7, 16),
    Path()
      ..moveTo(12, 20)
      ..lineTo(12, 12),
    Path()
      ..moveTo(17, 20)
      ..lineTo(17, 8),
    Path()
      ..moveTo(22, 4)
      ..lineTo(22, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Signal bars retract';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 20);
    canvas.scale(1, 1 - 0.5 * pulse);
    canvas.translate(-12, -20);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
