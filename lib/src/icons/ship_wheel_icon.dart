import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShipWheelIcon extends DrawIconBase {
  const ShipWheelIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 8)),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 9.5),
    Path()
      ..moveTo(19, 5)
      ..lineTo(13.77, 10.23),
    Path()
      ..moveTo(22, 12)
      ..lineTo(14.5, 12),
    Path()
      ..moveTo(19, 19)
      ..lineTo(13.77, 13.77),
    Path()
      ..moveTo(12, 14.5)
      ..lineTo(12, 22),
    Path()
      ..moveTo(10.23, 13.77)
      ..lineTo(5, 19),
    Path()
      ..moveTo(9.5, 12)
      ..lineTo(2, 12),
    Path()
      ..moveTo(10.23, 10.23)
      ..lineTo(5, 5),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 2.5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Wheel turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(1.1 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
