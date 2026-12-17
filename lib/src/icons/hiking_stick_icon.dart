import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HikingStickIcon extends DrawIconBase {
  const HikingStickIcon({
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
      ..moveTo(13.5, 10.5)
      ..lineTo(2, 22),
    Path()
      ..moveTo(16.352, 11.648)
      ..arcToPoint(const Offset(14.648, 11.648),
          radius: const Radius.circular(1.205))
      ..lineTo(12.352, 9.352)
      ..arcToPoint(const Offset(12.352, 7.648),
          radius: const Radius.circular(1.205))
      ..lineTo(13.072, 6.928)
      ..arcToPoint(const Offset(14.094, 6.382),
          radius: const Radius.circular(2))
      ..lineTo(14.693, 6.262)
      ..arcToPoint(const Offset(16.262, 4.692),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16.382, 4.094)
      ..arcToPoint(const Offset(16.928, 3.072),
          radius: const Radius.circular(2))
      ..lineTo(17.648, 2.352)
      ..arcToPoint(const Offset(19.352, 2.352),
          radius: const Radius.circular(1.205))
      ..lineTo(21.648, 4.648)
      ..arcToPoint(const Offset(21.648, 6.352),
          radius: const Radius.circular(1.205))
      ..lineTo(15.628, 12.372)
      ..arcToPoint(const Offset(18.628, 15.372),
          radius: const Radius.circular(1), largeArc: true, clockwise: false)
      ..lineTo(18.829, 15.171)
      ..arcToPoint(const Offset(21, 9.93),
          radius: const Radius.circular(7.4), clockwise: false)
      ..lineTo(21, 7),
    Path()
      ..moveTo(6, 21)
      ..lineTo(3, 18),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pole pivots on its tip';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(2, 22);
    canvas.rotate(-.12 * pulse);
    canvas.scale(1 - .1 * pulse);
    canvas.translate(-2, -22);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
