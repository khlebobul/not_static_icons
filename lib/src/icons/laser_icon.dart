import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LaserIcon extends DrawIconBase {
  const LaserIcon({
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
      ..moveTo(13, 8)
      ..lineTo(13.95, 7.05),
    Path()
      ..moveTo(13.95, 16.95)
      ..lineTo(13, 16),
    Path()
      ..moveTo(22, 12)
      ..lineTo(13, 12),
    Path()
      ..moveTo(4, 12)
      ..lineTo(2, 12),
    Path()
      ..moveTo(4.05, 16.95)
      ..lineTo(5, 16),
    Path()
      ..moveTo(5, 8)
      ..lineTo(4.05, 7.05),
    Path()
      ..moveTo(9, 12)
      ..lineTo(9.01, 12),
    Path()
      ..moveTo(9, 19)
      ..lineTo(9, 17),
    Path()
      ..moveTo(9, 7)
      ..lineTo(9, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Beam retracts toward the emitter';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.save();
    canvas.translate(13, 0);
    canvas.scale(1 - 0.65 * pulse, 1);
    canvas.translate(-13, 0);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
