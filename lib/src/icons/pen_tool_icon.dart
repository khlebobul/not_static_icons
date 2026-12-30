import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PenToolIcon extends DrawIconBase {
  const PenToolIcon({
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
      ..moveTo(18, 13)
      ..lineTo(17.346, 8.264)
      ..arcToPoint(const Offset(14.59, 4.998),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(5.427, 2.098)
      ..arcToPoint(const Offset(3.41, 2.591),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2.59, 3.41)
      ..arcToPoint(const Offset(2.098, 5.427),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4.998, 14.59)
      ..arcToPoint(const Offset(8.264, 17.346),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(13, 18),
    Path()
      ..moveTo(18.648, 12.352)
      ..arcToPoint(const Offset(20.352, 12.352),
          radius: const Radius.circular(1.205))
      ..lineTo(21.648, 13.648)
      ..arcToPoint(const Offset(21.648, 15.352),
          radius: const Radius.circular(1.205))
      ..lineTo(15.352, 21.648)
      ..arcToPoint(const Offset(13.648, 21.648),
          radius: const Radius.circular(1.205))
      ..lineTo(12.352, 20.352)
      ..arcToPoint(const Offset(12.352, 18.648),
          radius: const Radius.circular(1.205))
      ..close(),
    Path()
      ..moveTo(3, 3)
      ..lineTo(9.586, 9.586),
    Path()..addOval(Rect.fromCircle(center: const Offset(11, 11), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Nib pivots';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.055 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
