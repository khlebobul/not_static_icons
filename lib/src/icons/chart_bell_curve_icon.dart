import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ChartBellCurveIcon extends DrawIconBase {
  const ChartBellCurveIcon({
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
      ..moveTo(3, 3)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 21),
    Path()
      ..moveTo(7, 16)
      ..cubicTo(10.5, 16, 9.5, 6, 13, 6)
      ..cubicTo(16.5, 6, 15.5, 16, 19, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Bell curve rises from the baseline';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(13, 21);
    final scale = 1 + pulse * 0.14;
    canvas.scale(scale);
    canvas.translate(-13, -21);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
