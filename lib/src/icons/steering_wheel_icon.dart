import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SteeringWheelIcon extends DrawIconBase {
  const SteeringWheelIcon({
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
      ..moveTo(10.07, 11.483)
      ..lineTo(2.341, 9.412),
    Path()
      ..moveTo(12, 22)
      ..lineTo(12, 14),
    Path()
      ..moveTo(13.933, 11.483)
      ..lineTo(21.661, 9.412),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Wheel turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(0.6 * wave);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
