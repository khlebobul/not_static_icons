import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MoveDiagonal2Icon extends DrawIconBase {
  const MoveDiagonal2Icon({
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
      ..moveTo(5, 11)
      ..lineTo(5, 5)
      ..lineTo(11, 5),
    Path()
      ..moveTo(5, 5)
      ..lineTo(19, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrowheads spread along the diagonal';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 + 0.32 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
