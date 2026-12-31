import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RotateCwSquareIcon extends DrawIconBase {
  const RotateCwSquareIcon({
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
      ..moveTo(12, 5)
      ..lineTo(6, 5)
      ..arcToPoint(const Offset(4, 7),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 10),
    Path()
      ..moveTo(9, 8)
      ..lineTo(12, 5)
      ..lineTo(9, 2),
    Path()
      ..moveTo(4, 14)
      ..lineTo(4, 18)
      ..arcToPoint(const Offset(6, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 20)
      ..arcToPoint(const Offset(20, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 7)
      ..arcToPoint(const Offset(18, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Square turns clockwise';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.26 * iconWave(animationValue).abs());
    canvas.rotate(1.57 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
