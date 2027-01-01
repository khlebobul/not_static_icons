import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SnowflakeIcon extends DrawIconBase {
  const SnowflakeIcon({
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
      ..moveTo(10, 20)
      ..lineTo(8.75, 17.5)
      ..lineTo(6, 18),
    Path()
      ..moveTo(10, 4)
      ..lineTo(8.75, 6.5)
      ..lineTo(6, 6),
    Path()
      ..moveTo(14, 20)
      ..lineTo(15.25, 17.5)
      ..lineTo(18, 18),
    Path()
      ..moveTo(14, 4)
      ..lineTo(15.25, 6.5)
      ..lineTo(18, 6),
    Path()
      ..moveTo(17, 21)
      ..lineTo(14, 15)
      ..lineTo(10, 15),
    Path()
      ..moveTo(17, 3)
      ..lineTo(14, 9)
      ..lineTo(15.5, 12),
    Path()
      ..moveTo(2, 12)
      ..lineTo(8.5, 12)
      ..lineTo(10, 9),
    Path()
      ..moveTo(20, 10)
      ..lineTo(18.5, 12)
      ..lineTo(20, 14),
    Path()
      ..moveTo(22, 12)
      ..lineTo(15.5, 12)
      ..lineTo(14, 15),
    Path()
      ..moveTo(4, 10)
      ..lineTo(5.5, 12)
      ..lineTo(4, 14),
    Path()
      ..moveTo(7, 21)
      ..lineTo(10, 15)
      ..lineTo(8.5, 12),
    Path()
      ..moveTo(7, 3)
      ..lineTo(10, 9)
      ..lineTo(14, 9),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Snowflake spins';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(1.25 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
