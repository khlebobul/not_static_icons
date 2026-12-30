import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PiIcon extends DrawIconBase {
  const PiIcon({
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
      ..moveTo(9, 4)
      ..lineTo(9, 20),
    Path()
      ..moveTo(4, 7)
      ..cubicTo(4, 5.3, 5.3, 4, 7, 4)
      ..lineTo(20, 4),
    Path()
      ..moveTo(18, 20)
      ..cubicTo(16.3, 20, 15, 18.7, 15, 17)
      ..lineTo(15, 4),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Symbol leans forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 12);
    canvas.skew(-0.13 * pulse, 0);
    canvas.translate(0, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
