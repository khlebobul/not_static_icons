import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NepaliRupeeIcon extends DrawIconBase {
  const NepaliRupeeIcon({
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
      ..moveTo(14, 20)
      ..lineTo(6, 12)
      ..lineTo(10, 12)
      ..cubicTo(15.333, 12, 15.333, 4, 10, 4),
    Path()
      ..moveTo(14, 8)
      ..cubicTo(18.078, 8, 19.038, 12.678, 16.88, 14.88),
    Path()
      ..moveTo(6, 4)
      ..lineTo(18, 4),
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
