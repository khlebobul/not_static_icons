import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PoundSterlingIcon extends DrawIconBase {
  const PoundSterlingIcon({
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
      ..moveTo(17, 18)
      ..arcToPoint(const Offset(15, 20), radius: const Radius.circular(2))
      ..lineTo(5, 20)
      ..arcToPoint(const Offset(8, 17),
          radius: const Radius.circular(3), clockwise: false)
      ..lineTo(8, 8)
      ..arcToPoint(const Offset(16, 8), radius: const Radius.circular(4)),
    Path()
      ..moveTo(6, 12)
      ..lineTo(13, 12),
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
    canvas.skew(-0.13 * pulse, 0);
    canvas.translate(0, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
