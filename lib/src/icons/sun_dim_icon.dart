import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SunDimIcon extends DrawIconBase {
  const SunDimIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 4)),
    Path()
      ..moveTo(12, 4)
      ..lineTo(12.01, 4),
    Path()
      ..moveTo(20, 12)
      ..lineTo(20.01, 12),
    Path()
      ..moveTo(12, 20)
      ..lineTo(12.01, 20),
    Path()
      ..moveTo(4, 12)
      ..lineTo(4.01, 12),
    Path()
      ..moveTo(17.657, 6.343)
      ..lineTo(17.667, 6.343),
    Path()
      ..moveTo(17.657, 17.657)
      ..lineTo(17.667, 17.657),
    Path()
      ..moveTo(6.343, 17.657)
      ..lineTo(6.353, 17.657),
    Path()
      ..moveTo(6.343, 6.343)
      ..lineTo(6.353, 6.343),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sun rays rotate';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(1.2 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
