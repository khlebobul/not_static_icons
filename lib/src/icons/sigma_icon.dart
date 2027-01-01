import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SigmaIcon extends DrawIconBase {
  const SigmaIcon({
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
      ..moveTo(18, 7)
      ..lineTo(18, 5)
      ..arcToPoint(const Offset(17, 4),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6.5, 4)
      ..arcToPoint(const Offset(6.1, 4.8),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(10.6, 10.8)
      ..arcToPoint(const Offset(10.6, 13.2), radius: const Radius.circular(2))
      ..lineTo(6.1, 19.2)
      ..arcToPoint(const Offset(6.5, 20),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(17, 20)
      ..arcToPoint(const Offset(18, 19),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(18, 17),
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
