import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SaveCheckIcon extends DrawIconBase {
  const SaveCheckIcon({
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
      ..moveTo(12.5, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(15.2, 3)
      ..arcToPoint(const Offset(16.6, 3.6), radius: const Radius.circular(2))
      ..lineTo(20.4, 7.4)
      ..arcToPoint(const Offset(21, 8.8), radius: const Radius.circular(2))
      ..lineTo(21, 13.15),
    Path()
      ..moveTo(16, 19)
      ..lineTo(18, 21)
      ..lineTo(22, 17),
    Path()
      ..moveTo(17, 15.13)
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
  String get animationDescription => 'Check mark lifts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, -1.5 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
