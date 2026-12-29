import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MagnetIcon extends DrawIconBase {
  const MagnetIcon({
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
      ..moveTo(12, 15)
      ..lineTo(16, 19),
    Path()
      ..moveTo(2.352, 10.648)
      ..arcToPoint(const Offset(2.352, 12.352),
          radius: const Radius.circular(1.205), clockwise: false)
      ..lineTo(4.648, 14.648)
      ..arcToPoint(const Offset(6.352, 14.648),
          radius: const Radius.circular(1.205), clockwise: false)
      ..lineTo(12.381, 8.619)
      ..arcToPoint(const Offset(15.381, 11.619),
          radius: const Radius.circular(1), largeArc: true)
      ..lineTo(9.352, 17.648)
      ..arcToPoint(const Offset(9.352, 19.352),
          radius: const Radius.circular(1.205), clockwise: false)
      ..lineTo(11.648, 21.648)
      ..arcToPoint(const Offset(13.352, 21.648),
          radius: const Radius.circular(1.205), clockwise: false)
      ..lineTo(19.717, 15.281)
      ..arcToPoint(const Offset(8.716, 4.282),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(5, 8)
      ..lineTo(9, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Magnet pulls toward its poles';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(4, 20);
    canvas.scale(1 - 0.17 * pulse);
    canvas.translate(-4, -20);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
