import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ChevronsFromAxisDashedVerticalIcon extends DrawIconBase {
  const ChevronsFromAxisDashedVerticalIcon({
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
      ..moveTo(12, 14)
      ..lineTo(12, 16),
    Path()
      ..moveTo(12, 20)
      ..lineTo(12, 22),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 4),
    Path()
      ..moveTo(12, 8)
      ..lineTo(12, 10),
    Path()
      ..moveTo(17, 8)
      ..lineTo(21, 12)
      ..lineTo(17, 16),
    Path()
      ..moveTo(7, 8)
      ..lineTo(3, 12)
      ..lineTo(7, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Both sides move away from the axis';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(pulse * -0.75, 0);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(pulse * 0.75, 0);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
