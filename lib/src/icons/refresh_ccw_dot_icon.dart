import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RefreshCcwDotIcon extends DrawIconBase {
  const RefreshCcwDotIcon({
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
      ..moveTo(21, 12)
      ..arcToPoint(const Offset(12, 3),
          radius: const Radius.circular(9), clockwise: false)
      ..arcToPoint(const Offset(5.26, 5.74),
          radius: const Radius.circular(9.75), clockwise: false)
      ..lineTo(3, 8),
    Path()
      ..moveTo(3, 3)
      ..lineTo(3, 8)
      ..lineTo(8, 8),
    Path()
      ..moveTo(3, 12)
      ..arcToPoint(const Offset(12, 21),
          radius: const Radius.circular(9), clockwise: false)
      ..arcToPoint(const Offset(18.74, 18.26),
          radius: const Radius.circular(9.75), clockwise: false)
      ..lineTo(21, 16),
    Path()
      ..moveTo(16, 16)
      ..lineTo(21, 16)
      ..lineTo(21, 21),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 1)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrows turn counterclockwise';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 1.04 * pulse * (1 - pulse));
    canvas.rotate(-1.57 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
