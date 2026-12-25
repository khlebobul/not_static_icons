import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LaptopIcon extends DrawIconBase {
  const LaptopIcon({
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
      ..moveTo(18, 5)
      ..arcToPoint(const Offset(20, 7), radius: const Radius.circular(2))
      ..lineTo(20, 15.526)
      ..arcToPoint(const Offset(20.212, 16.423),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21.28, 18.55)
      ..arcToPoint(const Offset(20.38, 20), radius: const Radius.circular(1))
      ..lineTo(3.62, 20)
      ..arcToPoint(const Offset(2.72, 18.55), radius: const Radius.circular(1))
      ..lineTo(3.788, 16.423)
      ..arcToPoint(const Offset(4, 15.526),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 7)
      ..arcToPoint(const Offset(6, 5), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(20.054, 15.987)
      ..lineTo(3.946, 15.987),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Screen folds toward the keyboard';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, 16);
    canvas.scale(1, 1 - 0.42 * pulse);
    canvas.translate(0, -16);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
