import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareMousePointerIcon extends DrawIconBase {
  const SquareMousePointerIcon({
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
      ..moveTo(12.034, 12.681)
      ..arcToPoint(const Offset(12.681, 12.034),
          radius: const Radius.circular(0.498))
      ..lineTo(21.681, 15.534)
      ..arcToPoint(const Offset(21.648, 16.477),
          radius: const Radius.circular(0.5))
      ..lineTo(18.204, 17.545)
      ..arcToPoint(const Offset(17.544, 18.205),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16.477, 21.648)
      ..arcToPoint(const Offset(15.534, 21.681),
          radius: const Radius.circular(0.5))
      ..close(),
    Path()
      ..moveTo(21, 11)
      ..lineTo(21, 5)
      ..arcToPoint(const Offset(19, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(11, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pointer moves inward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(-2.0 * pulse, -2.0 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
