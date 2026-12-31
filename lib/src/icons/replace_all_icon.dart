import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ReplaceAllIcon extends DrawIconBase {
  const ReplaceAllIcon({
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
      ..moveTo(14, 14)
      ..arcToPoint(const Offset(15, 15), radius: const Radius.circular(1))
      ..lineTo(15, 20)
      ..arcToPoint(const Offset(14, 21), radius: const Radius.circular(1)),
    Path()
      ..moveTo(14, 4)
      ..arcToPoint(const Offset(15, 3), radius: const Radius.circular(1)),
    Path()
      ..moveTo(15, 10)
      ..arcToPoint(const Offset(14, 9), radius: const Radius.circular(1)),
    Path()
      ..moveTo(19, 14)
      ..arcToPoint(const Offset(20, 15), radius: const Radius.circular(1))
      ..lineTo(20, 20)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(1)),
    Path()
      ..moveTo(21, 4)
      ..arcToPoint(const Offset(20, 3),
          radius: const Radius.circular(1), clockwise: false),
    Path()
      ..moveTo(21, 9)
      ..arcToPoint(const Offset(20, 10), radius: const Radius.circular(1)),
    Path()
      ..moveTo(3, 7)
      ..lineTo(6, 10)
      ..lineTo(9, 7),
    Path()
      ..moveTo(6, 10)
      ..lineTo(6, 5)
      ..arcToPoint(const Offset(8, 3), radius: const Radius.circular(2))
      ..lineTo(10, 3),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 14, 7, 7), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Replacement arrow drops';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.save();
    canvas.translate(0, 2 * pulse);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.restore();
  }
}
