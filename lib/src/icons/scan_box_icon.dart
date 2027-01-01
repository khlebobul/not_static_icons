import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScanBoxIcon extends DrawIconBase {
  const ScanBoxIcon({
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
      ..lineTo(12, 17.5),
    Path()
      ..moveTo(17, 3)
      ..lineTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2))
      ..lineTo(21, 7),
    Path()
      ..moveTo(21, 17)
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(17, 21),
    Path()
      ..moveTo(3, 7)
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(7, 3),
    Path()
      ..moveTo(7, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 17),
    Path()
      ..moveTo(7.264, 9.252)
      ..lineTo(12, 12)
      ..lineTo(16.737, 9.252),
    Path()
      ..moveTo(7.995, 8.514)
      ..arcToPoint(const Offset(7, 10.244),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7, 13.76)
      ..arcToPoint(const Offset(7.996, 15.49),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10.996, 17.23)
      ..arcToPoint(const Offset(13.004, 17.23),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16.004, 15.49)
      ..arcToPoint(const Offset(17, 13.76),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 10.243)
      ..arcToPoint(const Offset(16.005, 8.513),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(13.005, 6.771)
      ..arcToPoint(const Offset(11.113, 6.707),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Box pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 + 0.18 * pulse);
    canvas.translate(-12.0, -12.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
  }
}
