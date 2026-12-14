import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ArrowsToAxisDashedHorizontalIcon extends DrawIconBase {
  const ArrowsToAxisDashedHorizontalIcon({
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
      ..moveTo(10, 12)
      ..lineTo(8, 12),
    Path()
      ..moveTo(12, 22)
      ..lineTo(12, 16),
    Path()
      ..moveTo(12, 8)
      ..lineTo(12, 2),
    Path()
      ..moveTo(15, 19)
      ..lineTo(12, 16)
      ..lineTo(9, 19),
    Path()
      ..moveTo(15, 5)
      ..lineTo(12, 8)
      ..lineTo(9, 5),
    Path()
      ..moveTo(16, 12)
      ..lineTo(14, 12),
    Path()
      ..moveTo(22, 12)
      ..lineTo(20, 12),
    Path()
      ..moveTo(4, 12)
      ..lineTo(2, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Both sides move toward the axis';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.save();
    canvas.translate(0, pulse * 0.85);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, pulse * -0.85);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
