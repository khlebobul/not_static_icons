import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareArrowDownExitIcon extends DrawIconBase {
  const SquareArrowDownExitIcon({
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
      ..moveTo(12, 11)
      ..lineTo(12, 21),
    Path()
      ..moveTo(17.67, 21)
      ..lineTo(19, 21)
      ..arcToPoint(const Offset(21, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 5)
      ..arcToPoint(const Offset(19, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6.33, 21),
    Path()
      ..moveTo(8, 17)
      ..lineTo(12, 21)
      ..lineTo(16, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow slides down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, 1.3 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
