import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Settings2Icon extends DrawIconBase {
  const Settings2Icon({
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
      ..moveTo(14, 17)
      ..lineTo(5, 17),
    Path()
      ..moveTo(19, 7)
      ..lineTo(10, 7),
    Path()..addOval(Rect.fromCircle(center: const Offset(17, 17), radius: 3)),
    Path()..addOval(Rect.fromCircle(center: const Offset(7, 7), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Controls slide inward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.26 * pulse, 1);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
