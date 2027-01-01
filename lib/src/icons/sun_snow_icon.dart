import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SunSnowIcon extends DrawIconBase {
  const SunSnowIcon({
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
      ..moveTo(10, 21)
      ..lineTo(10, 20),
    Path()
      ..moveTo(10, 4)
      ..lineTo(10, 3),
    Path()
      ..moveTo(10, 9)
      ..arcToPoint(const Offset(10, 15),
          radius: const Radius.circular(3), clockwise: false),
    Path()
      ..moveTo(14, 20)
      ..lineTo(15.25, 17.5)
      ..lineTo(18, 18),
    Path()
      ..moveTo(14, 4)
      ..lineTo(15.25, 6.5)
      ..lineTo(18, 6),
    Path()
      ..moveTo(17, 21)
      ..lineTo(14, 15)
      ..lineTo(15.5, 12)
      ..lineTo(22, 12),
    Path()
      ..moveTo(17, 3)
      ..lineTo(14, 9)
      ..lineTo(15.5, 12),
    Path()
      ..moveTo(2, 12)
      ..lineTo(3, 12),
    Path()
      ..moveTo(20, 10)
      ..lineTo(18.5, 12)
      ..lineTo(20, 14),
    Path()
      ..moveTo(3.64, 18.36)
      ..lineTo(4.34, 17.66),
    Path()
      ..moveTo(4.34, 6.34)
      ..lineTo(3.64, 5.64),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Seasons turn';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(0.42 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
