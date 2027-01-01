import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SkipBackIcon extends DrawIconBase {
  const SkipBackIcon({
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
      ..moveTo(17.971, 4.285)
      ..arcToPoint(const Offset(21, 6), radius: const Radius.circular(2))
      ..lineTo(21, 18)
      ..arcToPoint(const Offset(17.971, 19.715),
          radius: const Radius.circular(2))
      ..lineTo(7.974, 13.717)
      ..arcToPoint(const Offset(7.971, 10.285),
          radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(3, 20)
      ..lineTo(3, 4),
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
    canvas.translate(-1.5 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
