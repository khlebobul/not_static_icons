import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HazeIcon extends DrawIconBase {
  const HazeIcon({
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
      ..moveTo(5.2, 6.2)
      ..lineTo(6.6, 7.6),
    Path()
      ..moveTo(2, 13)
      ..lineTo(4, 13),
    Path()
      ..moveTo(20, 13)
      ..lineTo(22, 13),
    Path()
      ..moveTo(17.4, 7.6)
      ..lineTo(18.8, 6.2),
    Path()
      ..moveTo(22, 17)
      ..lineTo(2, 17),
    Path()
      ..moveTo(22, 21)
      ..lineTo(2, 21),
    Path()
      ..moveTo(16, 13)
      ..arcToPoint(const Offset(8, 13),
          radius: const Radius.circular(4), clockwise: false),
    Path()
      ..moveTo(12, 5)
      ..lineTo(12, 2.5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Haze drifts across the horizon';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.save();
    canvas.translate(1.5 * wave, 0);
    canvas.translate(12, 17);
    canvas.scale(1 - .16 * pulse, 1);
    canvas.translate(-12, -17);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(-1.5 * wave, 0);
    canvas.translate(12, 21);
    canvas.scale(1 - .16 * pulse, 1);
    canvas.translate(-12, -21);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
