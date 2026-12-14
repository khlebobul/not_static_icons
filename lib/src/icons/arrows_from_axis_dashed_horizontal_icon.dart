import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ArrowsFromAxisDashedHorizontalIcon extends DrawIconBase {
  const ArrowsFromAxisDashedHorizontalIcon({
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
      ..moveTo(12, 16)
      ..lineTo(12, 22),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 8),
    Path()
      ..moveTo(16, 12)
      ..lineTo(14, 12),
    Path()
      ..moveTo(22, 12)
      ..lineTo(20, 12),
    Path()
      ..moveTo(4, 12)
      ..lineTo(2, 12),
    Path()
      ..moveTo(9, 19)
      ..lineTo(12, 22)
      ..lineTo(15, 19),
    Path()
      ..moveTo(9, 5)
      ..lineTo(12, 2)
      ..lineTo(15, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Both sides move away from the axis';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(0, pulse * -0.45);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, pulse * 0.45);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
