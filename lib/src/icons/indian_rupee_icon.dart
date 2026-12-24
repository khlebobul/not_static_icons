import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class IndianRupeeIcon extends DrawIconBase {
  const IndianRupeeIcon({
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
      ..moveTo(6, 4)
      ..lineTo(18, 4),
    Path()
      ..moveTo(6, 8)
      ..lineTo(18, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lower bar slides across the rupee';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(2 * wave, 0);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
