import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RussianRubleIcon extends DrawIconBase {
  const RussianRubleIcon({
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
      ..moveTo(4, 16)
      ..lineTo(10, 16),
    Path()
      ..moveTo(7, 20)
      ..lineTo(7, 5)
      ..arcToPoint(const Offset(8, 4), radius: const Radius.circular(1))
      ..lineTo(14, 4)
      ..arcToPoint(const Offset(14, 12), radius: const Radius.circular(4))
      ..lineTo(4, 12),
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
    canvas.skew(-0.12 * pulse, 0);
    canvas.translate(0, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
