import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CircleArrowDownRightExitIcon extends DrawIconBase {
  const CircleArrowDownRightExitIcon({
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
      ..moveTo(12, 22)
      ..arcToPoint(const Offset(22, 12),
          radius: const Radius.circular(10), largeArc: true),
    Path()
      ..moveTo(22, 22)
      ..lineTo(12, 12),
    Path()
      ..moveTo(22, 16)
      ..lineTo(22, 22)
      ..lineTo(16, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow slides diagonally out of the ring';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(pulse * 0.45, pulse * 0.45);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
