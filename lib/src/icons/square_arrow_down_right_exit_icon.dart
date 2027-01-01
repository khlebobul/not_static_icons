import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareArrowDownRightExitIcon extends DrawIconBase {
  const SquareArrowDownRightExitIcon({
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
    Path()
      ..moveTo(21, 21)
      ..lineTo(12, 12),
    Path()
      ..moveTo(21, 15)
      ..lineTo(21, 21)
      ..lineTo(15, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow slides down right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(1.3 * pulse, 1.3 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
