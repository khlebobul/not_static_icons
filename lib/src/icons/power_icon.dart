import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PowerIcon extends DrawIconBase {
  const PowerIcon({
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
      ..lineTo(12, 12),
    Path()
      ..moveTo(18.4, 6.6)
      ..arcToPoint(const Offset(5.63, 6.64),
          radius: const Radius.circular(9), largeArc: true),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Power switch presses down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, 2.4 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
