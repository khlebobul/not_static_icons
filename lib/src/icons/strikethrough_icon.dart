import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StrikethroughIcon extends DrawIconBase {
  const StrikethroughIcon({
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
      ..moveTo(16, 4)
      ..lineTo(9, 4)
      ..arcToPoint(const Offset(6.17, 8),
          radius: const Radius.circular(3), clockwise: false),
    Path()
      ..moveTo(14, 12)
      ..arcToPoint(const Offset(14, 20), radius: const Radius.circular(4))
      ..lineTo(6, 20),
    Path()
      ..moveTo(4, 12)
      ..lineTo(20, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Strike retracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(4.0, 12.0);
    canvas.scale(1 - 0.5 * pulse, 1);
    canvas.translate(-4.0, -12.0);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
