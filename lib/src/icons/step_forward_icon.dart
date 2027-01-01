import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StepForwardIcon extends DrawIconBase {
  const StepForwardIcon({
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
      ..moveTo(10.029, 4.285)
      ..arcToPoint(const Offset(7, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7, 18)
      ..arcToPoint(const Offset(10.029, 19.715),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20.026, 13.717)
      ..arcToPoint(const Offset(20.029, 10.285),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(3, 4)
      ..lineTo(3, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Triangle moves right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(1.4 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
