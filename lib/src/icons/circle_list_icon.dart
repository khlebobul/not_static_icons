import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CircleListIcon extends DrawIconBase {
  const CircleListIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
    Path()
      ..moveTo(12, 12)
      ..lineTo(16, 12),
    Path()
      ..moveTo(12, 16)
      ..lineTo(16, 16),
    Path()
      ..moveTo(12, 8)
      ..lineTo(16, 8),
    Path()
      ..moveTo(8, 12)
      ..lineTo(8.01, 12),
    Path()
      ..moveTo(8, 16)
      ..lineTo(8.01, 16),
    Path()
      ..moveTo(8, 8)
      ..lineTo(8.01, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'List rows extend in sequence';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(12, 8);
    canvas.scale(1 + .6 * pulse * (1 + wave), 1);
    canvas.translate(-12, -8);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 + .8 * pulse, 1);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(12, 16);
    canvas.scale(1 + .6 * pulse * (1 - wave), 1);
    canvas.translate(-12, -16);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
