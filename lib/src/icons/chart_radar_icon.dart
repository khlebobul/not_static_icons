import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ChartRadarIcon extends DrawIconBase {
  const ChartRadarIcon({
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
      ..moveTo(12, 2)
      ..lineTo(12, 12),
    Path()
      ..moveTo(16, 18)
      ..lineTo(19.085, 9.875)
      ..lineTo(12, 4.103)
      ..lineTo(3.473, 9.442)
      ..lineTo(6.669, 19.996)
      ..close(),
    Path()
      ..moveTo(2, 9)
      ..lineTo(12, 12)
      ..lineTo(18, 21),
    Path()
      ..moveTo(6, 21)
      ..lineTo(12, 12)
      ..lineTo(22, 9),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Radar polygon expands from the center';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 + pulse * 0.1;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
