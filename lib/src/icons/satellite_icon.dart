import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SatelliteIcon extends DrawIconBase {
  const SatelliteIcon({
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
      ..moveTo(13.5, 6.5)
      ..lineTo(10.352, 3.352)
      ..arcToPoint(const Offset(8.648, 3.352),
          radius: const Radius.circular(1.205), clockwise: false)
      ..lineTo(6.352, 5.648)
      ..arcToPoint(const Offset(6.352, 7.352),
          radius: const Radius.circular(1.205), clockwise: false)
      ..lineTo(9.5, 10.5),
    Path()
      ..moveTo(16.5, 7.5)
      ..lineTo(19, 5),
    Path()
      ..moveTo(17.5, 10.5)
      ..lineTo(20.648, 13.648)
      ..arcToPoint(const Offset(20.648, 15.352),
          radius: const Radius.circular(1.205))
      ..lineTo(18.352, 17.648)
      ..arcToPoint(const Offset(16.648, 17.648),
          radius: const Radius.circular(1.205))
      ..lineTo(13.5, 14.5),
    Path()
      ..moveTo(9, 21)
      ..arcToPoint(const Offset(3, 15),
          radius: const Radius.circular(6), clockwise: false),
    Path()
      ..moveTo(9.352, 10.648)
      ..arcToPoint(const Offset(9.352, 12.352),
          radius: const Radius.circular(1.205), clockwise: false)
      ..lineTo(11.648, 14.648)
      ..arcToPoint(const Offset(13.352, 14.648),
          radius: const Radius.circular(1.205), clockwise: false)
      ..lineTo(17.648, 10.352)
      ..arcToPoint(const Offset(17.648, 8.648),
          radius: const Radius.circular(1.205), clockwise: false)
      ..lineTo(15.352, 6.352)
      ..arcToPoint(const Offset(13.648, 6.352),
          radius: const Radius.circular(1.205), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Satellite tilts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(0.09 * wave);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
