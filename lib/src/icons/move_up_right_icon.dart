import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MoveUpRightIcon extends DrawIconBase {
  const MoveUpRightIcon({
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
      ..moveTo(13, 5)
      ..lineTo(19, 5)
      ..lineTo(19, 11),
    Path()
      ..moveTo(19, 5)
      ..lineTo(5, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow moves up and right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(2.8 * pulse, -2.8 * pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
