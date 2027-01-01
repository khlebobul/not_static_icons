import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SaveOffIcon extends DrawIconBase {
  const SaveOffIcon({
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
      ..moveTo(13, 13)
      ..lineTo(8, 13)
      ..arcToPoint(const Offset(7, 14),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(7, 21),
    Path()
      ..moveTo(14, 8)
      ..lineTo(15, 8),
    Path()
      ..moveTo(17, 21)
      ..lineTo(17, 17),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(20.41, 20.41)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(3.59, 3.59), radius: const Radius.circular(2)),
    Path()
      ..moveTo(9, 3)
      ..lineTo(15.2, 3)
      ..arcToPoint(const Offset(16.6, 3.6), radius: const Radius.circular(2))
      ..lineTo(20.4, 7.4)
      ..arcToPoint(const Offset(21, 8.8), radius: const Radius.circular(2))
      ..lineTo(21, 15),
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
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
