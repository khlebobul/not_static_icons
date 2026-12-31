import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ReplyAllIcon extends DrawIconBase {
  const ReplyAllIcon({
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
      ..moveTo(12, 17)
      ..lineTo(7, 12)
      ..lineTo(12, 7),
    Path()
      ..moveTo(22, 18)
      ..lineTo(22, 16)
      ..arcToPoint(const Offset(18, 12),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(7, 12),
    Path()
      ..moveTo(7, 17)
      ..lineTo(2, 12)
      ..lineTo(7, 7),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrows compress toward the left';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(2, 12);
    canvas.scale(1 - 0.18 * pulse, 1);
    canvas.translate(-2, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
