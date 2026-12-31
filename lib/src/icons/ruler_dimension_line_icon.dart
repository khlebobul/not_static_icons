import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RulerDimensionLineIcon extends DrawIconBase {
  const RulerDimensionLineIcon({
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
      ..moveTo(10, 15)
      ..lineTo(10, 12),
    Path()
      ..moveTo(14, 15)
      ..lineTo(14, 12),
    Path()
      ..moveTo(18, 15)
      ..lineTo(18, 12),
    Path()
      ..moveTo(2, 8)
      ..lineTo(2, 4),
    Path()
      ..moveTo(22, 6)
      ..lineTo(2, 6),
    Path()
      ..moveTo(22, 8)
      ..lineTo(22, 4),
    Path()
      ..moveTo(6, 15)
      ..lineTo(6, 12),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 12, 20, 8), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Dimension line contracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.save();
    canvas.translate(12, 6);
    canvas.scale(1 - 0.3 * pulse, 1);
    canvas.translate(-12, -6);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
