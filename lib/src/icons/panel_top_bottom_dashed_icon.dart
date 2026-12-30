import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PanelTopBottomDashedIcon extends DrawIconBase {
  const PanelTopBottomDashedIcon({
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
      ..moveTo(14, 15)
      ..lineTo(15, 15),
    Path()
      ..moveTo(14, 9)
      ..lineTo(15, 9),
    Path()
      ..moveTo(19, 15)
      ..lineTo(21, 15),
    Path()
      ..moveTo(19, 9)
      ..lineTo(21, 9),
    Path()
      ..moveTo(3, 15)
      ..lineTo(5, 15),
    Path()
      ..moveTo(3, 9)
      ..lineTo(5, 9),
    Path()
      ..moveTo(9, 15)
      ..lineTo(10, 15),
    Path()
      ..moveTo(9, 9)
      ..lineTo(10, 9),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Dashed dividers move inward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[8], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.24 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.restore();
  }
}
