import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PencilSparklesIcon extends DrawIconBase {
  const PencilSparklesIcon({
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
      ..moveTo(10, 3)
      ..lineTo(8, 3),
    Path()
      ..moveTo(15.007, 5.008)
      ..lineTo(18.994, 8.994),
    Path()
      ..moveTo(20, 15)
      ..lineTo(20, 19),
    Path()
      ..moveTo(21.174, 6.813)
      ..arcToPoint(const Offset(17.188, 2.826),
          radius: const Radius.circular(2.82), clockwise: false)
      ..lineTo(3.842, 16.175)
      ..arcToPoint(const Offset(3.342, 17.005),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2.021, 21.357)
      ..arcToPoint(const Offset(2.644, 21.979),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(6.997, 20.659)
      ..arcToPoint(const Offset(7.827, 20.162),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(22, 17)
      ..lineTo(18, 17),
    Path()
      ..moveTo(4, 5)
      ..lineTo(4, 9),
    Path()
      ..moveTo(6, 7)
      ..lineTo(2, 7),
    Path()
      ..moveTo(9, 2)
      ..lineTo(9, 4),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sparkles blink';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.8 * pulse));
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
  }
}
