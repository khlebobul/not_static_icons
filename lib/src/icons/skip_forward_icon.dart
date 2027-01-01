import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SkipForwardIcon extends DrawIconBase {
  const SkipForwardIcon({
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
      ..moveTo(21, 4)
      ..lineTo(21, 20),
    Path()
      ..moveTo(6.029, 4.285)
      ..arcToPoint(const Offset(3, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 18)
      ..arcToPoint(const Offset(6.029, 19.715),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16.026, 13.717)
      ..arcToPoint(const Offset(16.029, 10.285),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Triangle moves right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(1.5 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
