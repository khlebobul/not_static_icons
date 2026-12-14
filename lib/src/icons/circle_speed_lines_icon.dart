import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CircleSpeedLinesIcon extends DrawIconBase {
  const CircleSpeedLinesIcon({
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
      ..moveTo(6, 12)
      ..lineTo(2, 12),
    Path()
      ..moveTo(7.338, 17)
      ..lineTo(4, 17),
    Path()
      ..moveTo(7.338, 7)
      ..lineTo(3.5, 7),
    Path()..addOval(Rect.fromCircle(center: const Offset(16, 12), radius: 6)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Circle speeds ahead of the motion lines';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(pulse * 0.45, 0);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
