import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SpoolIcon extends DrawIconBase {
  const SpoolIcon({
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
      ..moveTo(17, 13.44)
      ..lineTo(4.442, 17.082)
      ..arcToPoint(const Offset(4.982, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 21)
      ..arcToPoint(const Offset(19.558, 17.079),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18.443, 16.759)
      ..arcToPoint(const Offset(17, 14.837), radius: const Radius.circular(2))
      ..lineTo(17, 7.66),
    Path()
      ..moveTo(7, 10.56)
      ..lineTo(19.558, 6.918)
      ..arcToPoint(const Offset(19.018, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 3)
      ..arcToPoint(const Offset(4.442, 6.921),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5.557, 7.241)
      ..arcToPoint(const Offset(7, 9.163), radius: const Radius.circular(2))
      ..lineTo(7, 16.341),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Spool rocks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(0.06 * wave);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
