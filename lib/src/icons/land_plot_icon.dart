import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LandPlotIcon extends DrawIconBase {
  const LandPlotIcon({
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
      ..moveTo(12, 8)
      ..lineTo(18, 5)
      ..lineTo(12, 2)
      ..lineTo(12, 12),
    Path()
      ..moveTo(8, 11.99)
      ..lineTo(2.5, 15.13)
      ..arcToPoint(const Offset(2.5, 16.87),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11, 21.73)
      ..arcToPoint(const Offset(13, 21.73),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21.5, 16.87)
      ..arcToPoint(const Offset(21.5, 15.13),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16, 12),
    Path()
      ..moveTo(6.49, 12.85)
      ..lineTo(17.51, 19.15),
    Path()
      ..moveTo(17.51, 12.85)
      ..lineTo(6.5, 19.15),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Flag waves over the plot';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 0);
    canvas.scale(1 - 0.4 * pulse, 1);
    canvas.translate(-12, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
