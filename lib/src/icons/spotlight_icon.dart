import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SpotlightIcon extends DrawIconBase {
  const SpotlightIcon({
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
      ..moveTo(15.295, 19.562)
      ..lineTo(16, 22),
    Path()
      ..moveTo(17, 16)
      ..lineTo(20.758, 18.098),
    Path()
      ..moveTo(19, 12.5)
      ..lineTo(22.026, 11.902),
    Path()
      ..moveTo(7.61, 6.3)
      ..arcToPoint(const Offset(3.69, 7.6),
          radius: const Radius.circular(3), clockwise: false)
      ..lineTo(2.31, 10.39)
      ..arcToPoint(const Offset(3.61, 14.3),
          radius: const Radius.circular(3), clockwise: false)
      ..lineTo(10.5, 17.897)
      ..arcToPoint(const Offset(11.842, 17.45),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14.948, 11.239)
      ..arcToPoint(const Offset(14.501, 9.898),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(8, 9)
      ..lineTo(8, 2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Light rays blink';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.8 * pulse));
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
  }
}
