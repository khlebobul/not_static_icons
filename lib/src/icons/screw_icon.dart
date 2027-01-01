import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScrewIcon extends DrawIconBase {
  const ScrewIcon({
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
      ..moveTo(10, 9)
      ..lineTo(10, 19),
    Path()
      ..moveTo(14, 13)
      ..lineTo(14, 15),
    Path()
      ..moveTo(16.5, 10.5)
      ..lineTo(5.706, 21.294)
      ..arcToPoint(const Offset(4.002, 22), radius: const Radius.circular(2.4))
      ..lineTo(2.5, 22)
      ..arcToPoint(const Offset(2, 21.5), radius: const Radius.circular(0.5))
      ..lineTo(2, 19.998)
      ..arcToPoint(const Offset(2.706, 18.294),
          radius: const Radius.circular(2.4))
      ..lineTo(13.5, 7.5),
    Path()
      ..moveTo(20.819, 11.575)
      ..arcToPoint(const Offset(21.788, 6.413),
          radius: const Radius.circular(6), clockwise: false)
      ..arcToPoint(const Offset(20.807, 6.194),
          radius: const Radius.circular(0.6), clockwise: false)
      ..lineTo(20.352, 6.648)
      ..arcToPoint(const Offset(18.648, 6.648),
          radius: const Radius.circular(1.2))
      ..lineTo(17.352, 5.352)
      ..arcToPoint(const Offset(17.352, 3.648),
          radius: const Radius.circular(1.2))
      ..lineTo(17.806, 3.195)
      ..arcToPoint(const Offset(17.587, 2.215),
          radius: const Radius.circular(0.595), clockwise: false)
      ..arcToPoint(const Offset(12.425, 3.182),
          radius: const Radius.circular(6), clockwise: false)
      ..arcToPoint(const Offset(12.203, 6.201),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17.799, 11.798)
      ..arcToPoint(const Offset(20.819, 11.576),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(6, 13)
      ..lineTo(6, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Screw sinks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 22.0);
    canvas.scale(1, 1 - 0.16 * pulse);
    canvas.translate(-12.0, -22.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
