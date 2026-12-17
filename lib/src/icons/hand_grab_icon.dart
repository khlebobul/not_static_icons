import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HandGrabIcon extends DrawIconBase {
  const HandGrabIcon({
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
      ..moveTo(18, 11.5)
      ..lineTo(18, 9)
      ..arcToPoint(const Offset(16, 7),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(14, 9),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14, 10.4),
    Path()
      ..moveTo(14, 10)
      ..lineTo(14, 8)
      ..arcToPoint(const Offset(12, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(10, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10, 10),
    Path()
      ..moveTo(10, 9.9)
      ..lineTo(10, 9)
      ..arcToPoint(const Offset(8, 7),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(6, 9),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 14),
    Path()
      ..moveTo(6, 14)
      ..arcToPoint(const Offset(4, 12),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(2, 14),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(18, 11)
      ..arcToPoint(const Offset(22, 11),
          radius: const Radius.circular(2), largeArc: true)
      ..lineTo(22, 14)
      ..arcToPoint(const Offset(14, 22), radius: const Radius.circular(8))
      ..lineTo(10, 22)
      ..arcToPoint(const Offset(2, 14), radius: const Radius.circular(8))
      ..arcToPoint(const Offset(6, 14),
          radius: const Radius.circular(2), largeArc: true),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Fingers curl toward the palm';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 20);
    canvas.scale(1 - .12 * pulse, 1 - .25 * pulse);
    canvas.translate(-12, -20);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
