import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RedoIcon extends DrawIconBase {
  const RedoIcon({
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
      ..moveTo(21, 7)
      ..lineTo(21, 13)
      ..lineTo(15, 13),
    Path()
      ..moveTo(3, 17)
      ..arcToPoint(const Offset(12, 8), radius: const Radius.circular(9))
      ..arcToPoint(const Offset(18, 10.3), radius: const Radius.circular(9))
      ..lineTo(21, 13),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow moves right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(1.4 * pulse, 0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
