import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class OmegaIcon extends DrawIconBase {
  const OmegaIcon({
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
      ..moveTo(3, 20)
      ..lineTo(7.5, 20)
      ..arcToPoint(const Offset(8, 19.5),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(8, 19.218)
      ..arcToPoint(const Offset(7.753, 18.781),
          radius: const Radius.circular(0.52), clockwise: false)
      ..arcToPoint(const Offset(16.247, 18.78),
          radius: const Radius.circular(8), largeArc: true)
      ..arcToPoint(const Offset(16, 19.218),
          radius: const Radius.circular(0.52), clockwise: false)
      ..lineTo(16, 19.5)
      ..arcToPoint(const Offset(16.5, 20),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(21, 20),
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
