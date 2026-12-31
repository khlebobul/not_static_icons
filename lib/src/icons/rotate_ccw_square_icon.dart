import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RotateCcwSquareIcon extends DrawIconBase {
  const RotateCcwSquareIcon({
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
      ..moveTo(20, 9)
      ..lineTo(20, 7)
      ..arcToPoint(const Offset(18, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12, 5),
    Path()
      ..moveTo(15, 2)
      ..lineTo(12, 5)
      ..lineTo(15, 8),
    Path()
      ..moveTo(20, 13)
      ..lineTo(20, 18)
      ..arcToPoint(const Offset(18, 20), radius: const Radius.circular(2))
      ..lineTo(6, 20)
      ..arcToPoint(const Offset(4, 18), radius: const Radius.circular(2))
      ..lineTo(4, 7)
      ..arcToPoint(const Offset(6, 5), radius: const Radius.circular(2))
      ..lineTo(8, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Square turns counterclockwise';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.26 * iconWave(animationValue).abs());
    canvas.rotate(-1.57 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
