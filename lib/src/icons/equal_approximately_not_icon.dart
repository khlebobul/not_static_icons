import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class EqualApproximatelyNotIcon extends DrawIconBase {
  const EqualApproximatelyNotIcon({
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
      ..moveTo(5, 15)
      ..arcToPoint(const Offset(12, 15), radius: const Radius.circular(6.5))
      ..arcToPoint(const Offset(19, 15),
          radius: const Radius.circular(6.5), clockwise: false),
    Path()
      ..moveTo(5, 9)
      ..arcToPoint(const Offset(12, 9), radius: const Radius.circular(6.5))
      ..arcToPoint(const Offset(19, 9),
          radius: const Radius.circular(6.5), clockwise: false),
    Path()
      ..moveTo(19, 5)
      ..lineTo(5, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash pulses across the approximation';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 - pulse * 0.12;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
