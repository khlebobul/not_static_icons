import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SectionIcon extends DrawIconBase {
  const SectionIcon({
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
      ..moveTo(16, 5)
      ..arcToPoint(const Offset(8, 5),
          radius: const Radius.elliptical(4, 3), clockwise: false)
      ..cubicTo(8, 9, 16, 8, 16, 12)
      ..arcToPoint(const Offset(8, 12), radius: const Radius.elliptical(4, 3)),
    Path()
      ..moveTo(8, 19)
      ..arcToPoint(const Offset(16, 19),
          radius: const Radius.elliptical(4, 3), clockwise: false)
      ..cubicTo(16, 15, 8, 16, 8, 12)
      ..arcToPoint(const Offset(16, 12), radius: const Radius.elliptical(4, 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Symbol leans forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 12);
    canvas.skew(-0.1 * pulse, 0);
    canvas.translate(0, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
