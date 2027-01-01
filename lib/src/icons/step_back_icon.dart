import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StepBackIcon extends DrawIconBase {
  const StepBackIcon({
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
      ..moveTo(13.971, 4.285)
      ..arcToPoint(const Offset(17, 6), radius: const Radius.circular(2))
      ..lineTo(17, 18)
      ..arcToPoint(const Offset(13.971, 19.715),
          radius: const Radius.circular(2))
      ..lineTo(3.974, 13.717)
      ..arcToPoint(const Offset(3.971, 10.285),
          radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(21, 20)
      ..lineTo(21, 4),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Triangle moves left';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(-1.4 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
