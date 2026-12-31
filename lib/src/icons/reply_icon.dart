import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ReplyIcon extends DrawIconBase {
  const ReplyIcon({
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
      ..moveTo(20, 18)
      ..lineTo(20, 16)
      ..arcToPoint(const Offset(16, 12),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(4, 12),
    Path()
      ..moveTo(9, 17)
      ..lineTo(4, 12)
      ..lineTo(9, 7),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow slides left';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(-2 * pulse, 0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
