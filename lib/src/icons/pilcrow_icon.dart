import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PilcrowIcon extends DrawIconBase {
  const PilcrowIcon({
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
      ..moveTo(13, 4)
      ..lineTo(13, 20),
    Path()
      ..moveTo(17, 4)
      ..lineTo(17, 20),
    Path()
      ..moveTo(19, 4)
      ..lineTo(9.5, 4)
      ..arcToPoint(const Offset(9.5, 13),
          radius: const Radius.circular(4.5), clockwise: false)
      ..lineTo(13, 13),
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
