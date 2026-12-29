import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MoveDownLeftIcon extends DrawIconBase {
  const MoveDownLeftIcon({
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
      ..moveTo(11, 19)
      ..lineTo(5, 19)
      ..lineTo(5, 13),
    Path()
      ..moveTo(19, 5)
      ..lineTo(5, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow moves down and left';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(-2.8 * pulse, 2.8 * pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
