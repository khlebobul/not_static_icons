import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MoveDownRightIcon extends DrawIconBase {
  const MoveDownRightIcon({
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
      ..moveTo(19, 13)
      ..lineTo(19, 19)
      ..lineTo(13, 19),
    Path()
      ..moveTo(5, 5)
      ..lineTo(19, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow moves down and right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(2.8 * pulse, 2.8 * pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
