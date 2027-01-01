import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SaveIcon extends DrawIconBase {
  const SaveIcon({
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
      ..moveTo(15.2, 3)
      ..arcToPoint(const Offset(16.6, 3.6), radius: const Radius.circular(2))
      ..lineTo(20.4, 7.4)
      ..arcToPoint(const Offset(21, 8.8), radius: const Radius.circular(2))
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(17, 21)
      ..lineTo(17, 14)
      ..arcToPoint(const Offset(16, 13),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(8, 13)
      ..arcToPoint(const Offset(7, 14),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(7, 21),
    Path()
      ..moveTo(7, 3)
      ..lineTo(7, 7)
      ..arcToPoint(const Offset(8, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(15, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Disk shutter retracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12.0, 3.0);
    canvas.scale(1, 1 - 0.33 * pulse);
    canvas.translate(-12.0, -3.0);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
