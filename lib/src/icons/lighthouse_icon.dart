import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LighthouseIcon extends DrawIconBase {
  const LighthouseIcon({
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
      ..moveTo(12, 3)
      ..lineTo(12, 2),
    Path()
      ..moveTo(16.066, 16.865)
      ..lineTo(7, 22)
      ..lineTo(9, 11)
      ..lineTo(9, 6)
      ..arcToPoint(const Offset(15, 6), radius: const Radius.circular(3))
      ..lineTo(15, 11)
      ..lineTo(17, 22),
    Path()
      ..moveTo(19.792, 4.5)
      ..lineTo(20.658, 4),
    Path()
      ..moveTo(19.797, 13.5)
      ..lineTo(20.663, 14),
    Path()
      ..moveTo(21, 9)
      ..lineTo(22, 9),
    Path()
      ..moveTo(3, 9)
      ..lineTo(2, 9),
    Path()
      ..moveTo(4.203, 13.5)
      ..lineTo(3.337, 14),
    Path()
      ..moveTo(4.208, 4.5)
      ..lineTo(3.342, 4),
    Path()
      ..moveTo(5.5, 22)
      ..lineTo(18.5, 22),
    Path()
      ..moveTo(7.932, 16.875)
      ..lineTo(15.309, 12.697),
    Path()
      ..moveTo(8, 11)
      ..lineTo(16, 11),
    Path()
      ..moveTo(8, 7)
      ..lineTo(16, 7),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Light rays sweep around the lantern';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.drawPath(_paths[11], paint);
    canvas.save();
    canvas.translate(12, 9);
    canvas.rotate(0.29 * wave);
    canvas.translate(-12, -9);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.restore();
  }
}
