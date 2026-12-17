import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BugStopIcon extends DrawIconBase {
  const BugStopIcon({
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
      ..moveTo(14.12, 3.88)
      ..lineTo(16, 2),
    Path()
      ..moveTo(18, 11)
      ..arcToPoint(const Offset(14, 7),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(10, 7)
      ..arcToPoint(const Offset(6, 11),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(6, 14)
      ..arcToPoint(const Offset(12, 20),
          radius: const Radius.circular(6), clockwise: false)
      ..lineTo(12, 11),
    Path()
      ..moveTo(21, 5)
      ..arcToPoint(const Offset(17.45, 8.97), radius: const Radius.circular(4)),
    Path()
      ..moveTo(3, 21)
      ..arcToPoint(const Offset(6.81, 17), radius: const Radius.circular(4)),
    Path()
      ..moveTo(3, 5)
      ..arcToPoint(const Offset(6.55, 8.97),
          radius: const Radius.circular(4), clockwise: false),
    Path()
      ..moveTo(6, 13)
      ..lineTo(2, 13),
    Path()
      ..moveTo(8, 2)
      ..lineTo(9.88, 3.88),
    Path()
      ..moveTo(9, 7.13)
      ..lineTo(9, 6)
      ..arcToPoint(const Offset(15, 6), radius: const Radius.circular(3))
      ..lineTo(15, 7.13),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(16, 15, 6, 6), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Stop square contracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.save();
    canvas.translate(19, 18);
    canvas.scale(1 - .45 * pulse);
    canvas.translate(-19, -18);
    canvas.drawPath(_paths[8], paint);
    canvas.restore();
  }
}
