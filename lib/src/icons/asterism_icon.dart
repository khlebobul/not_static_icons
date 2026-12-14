import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class AsterismIcon extends DrawIconBase {
  const AsterismIcon({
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
      ..lineTo(12, 10),
    Path()
      ..moveTo(14.5, 15)
      ..lineTo(21.5, 19),
    Path()
      ..moveTo(14.5, 19)
      ..lineTo(21.5, 15),
    Path()
      ..moveTo(18, 13)
      ..lineTo(18, 21),
    Path()
      ..moveTo(2.5, 15)
      ..lineTo(9.5, 19),
    Path()
      ..moveTo(2.5, 19)
      ..lineTo(9.5, 15),
    Path()
      ..moveTo(6, 13)
      ..lineTo(6, 21),
    Path()
      ..moveTo(8.5, 4)
      ..lineTo(15.5, 8),
    Path()
      ..moveTo(8.5, 8)
      ..lineTo(15.5, 4),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Upper and lower stars twinkle';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 6);
    final upperScale = 1 + pulse * 0.12;
    canvas.scale(upperScale);
    canvas.translate(-12, -6);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(18, 17);
    final lowerScale = 1 - pulse * 0.12;
    canvas.scale(lowerScale);
    canvas.translate(-18, -17);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(6, 17);
    canvas.scale(lowerScale);
    canvas.translate(-6, -17);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
  }
}
