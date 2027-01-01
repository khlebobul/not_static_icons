import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SaudiRiyalIcon extends DrawIconBase {
  const SaudiRiyalIcon({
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
      ..moveTo(10, 2.977)
      ..lineTo(10, 16.167)
      ..arcToPoint(const Offset(8.77, 18.013), radius: const Radius.circular(2))
      ..lineTo(4, 19.999),
    Path()
      ..moveTo(14, 4)
      ..lineTo(14, 13.523)
      ..arcToPoint(const Offset(15.371, 14.451),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(19, 13),
    Path()
      ..moveTo(19, 18)
      ..lineTo(14, 20),
    Path()
      ..moveTo(19, 8)
      ..lineTo(4, 14),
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
