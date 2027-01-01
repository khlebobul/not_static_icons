import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareArrowDownLeftExitIcon extends DrawIconBase {
  const SquareArrowDownLeftExitIcon({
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
      ..moveTo(13, 21)
      ..lineTo(19, 21)
      ..arcToPoint(const Offset(21, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 5)
      ..arcToPoint(const Offset(19, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 11),
    Path()
      ..moveTo(3, 21)
      ..lineTo(12, 12),
    Path()
      ..moveTo(9, 21)
      ..lineTo(3, 21)
      ..lineTo(3, 15),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow slides down left';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(-1.3 * pulse, 1.3 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
