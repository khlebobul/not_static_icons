import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LocateIcon extends DrawIconBase {
  const LocateIcon({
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
      ..moveTo(2, 12)
      ..lineTo(5, 12),
    Path()
      ..moveTo(19, 12)
      ..lineTo(22, 12),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 5),
    Path()
      ..moveTo(12, 19)
      ..lineTo(12, 22),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 7)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Crosshairs close in on the target';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.23 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
