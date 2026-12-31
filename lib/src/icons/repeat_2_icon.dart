import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Repeat2Icon extends DrawIconBase {
  const Repeat2Icon({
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
      ..moveTo(2, 9)
      ..lineTo(5, 6)
      ..lineTo(8, 9),
    Path()
      ..moveTo(13, 18)
      ..lineTo(7, 18)
      ..arcToPoint(const Offset(5, 16), radius: const Radius.circular(2))
      ..lineTo(5, 6),
    Path()
      ..moveTo(22, 15)
      ..lineTo(19, 18)
      ..lineTo(16, 15),
    Path()
      ..moveTo(11, 6)
      ..lineTo(17, 6)
      ..arcToPoint(const Offset(19, 8), radius: const Radius.circular(2))
      ..lineTo(19, 18),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Loop narrows';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.18 * pulse, 1);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
