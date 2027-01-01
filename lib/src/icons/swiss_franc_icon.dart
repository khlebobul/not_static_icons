import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SwissFrancIcon extends DrawIconBase {
  const SwissFrancIcon({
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
      ..moveTo(10, 10)
      ..lineTo(17, 10),
    Path()
      ..moveTo(10, 20)
      ..lineTo(10, 5)
      ..arcToPoint(const Offset(11, 4), radius: const Radius.circular(1))
      ..lineTo(18, 4),
    Path()
      ..moveTo(6, 16)
      ..lineTo(15, 16),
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
    canvas.skew(-0.1 * pulse, 0);
    canvas.translate(0, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
