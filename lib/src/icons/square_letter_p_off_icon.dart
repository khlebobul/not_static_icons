import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareLetterPOffIcon extends DrawIconBase {
  const SquareLetterPOffIcon({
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
      ..moveTo(12, 12)
      ..lineTo(13, 12)
      ..arcToPoint(const Offset(13, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(9.5, 8)
      ..arcToPoint(const Offset(9, 8.5),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(9, 9),
    Path()
      ..moveTo(15.343, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 8.657),
    Path()
      ..moveTo(22, 22)
      ..lineTo(2, 2),
    Path()
      ..moveTo(3.586, 3.586)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2))
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(20.414, 20.414),
          radius: const Radius.circular(2)),
    Path()
      ..moveTo(9, 14.657)
      ..lineTo(9, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
