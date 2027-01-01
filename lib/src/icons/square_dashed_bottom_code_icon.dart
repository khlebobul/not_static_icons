import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareDashedBottomCodeIcon extends DrawIconBase {
  const SquareDashedBottomCodeIcon({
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
      ..moveTo(10, 9.5)
      ..lineTo(8, 12)
      ..lineTo(10, 14.5),
    Path()
      ..moveTo(14, 21)
      ..lineTo(15, 21),
    Path()
      ..moveTo(14, 9.5)
      ..lineTo(16, 12)
      ..lineTo(14, 14.5),
    Path()
      ..moveTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2))
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2)),
    Path()
      ..moveTo(9, 21)
      ..lineTo(10, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Brackets spread';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 + 0.25 * pulse, 1);
    canvas.translate(-12.0, -12.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
