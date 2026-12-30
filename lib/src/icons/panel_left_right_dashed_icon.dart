import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PanelLeftRightDashedIcon extends DrawIconBase {
  const PanelLeftRightDashedIcon({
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
      ..moveTo(15, 10)
      ..lineTo(15, 9),
    Path()
      ..moveTo(15, 15)
      ..lineTo(15, 14),
    Path()
      ..moveTo(15, 21)
      ..lineTo(15, 19),
    Path()
      ..moveTo(15, 5)
      ..lineTo(15, 3),
    Path()
      ..moveTo(9, 10)
      ..lineTo(9, 9),
    Path()
      ..moveTo(9, 15)
      ..lineTo(9, 14),
    Path()
      ..moveTo(9, 21)
      ..lineTo(9, 19),
    Path()
      ..moveTo(9, 5)
      ..lineTo(9, 3),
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
