import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HandleBottomRightIcon extends DrawIconBase {
  const HandleBottomRightIcon({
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
      ..moveTo(21, 8)
      ..lineTo(8, 21),
    Path()
      ..moveTo(21, 15)
      ..lineTo(15, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Resize grip pulls inward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(-3 * pulse, -3 * pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
