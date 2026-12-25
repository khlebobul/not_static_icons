import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LifeBuoyIcon extends DrawIconBase {
  const LifeBuoyIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
    Path()
      ..moveTo(4.93, 4.93)
      ..lineTo(9.17, 9.17),
    Path()
      ..moveTo(14.83, 9.17)
      ..lineTo(19.07, 4.93),
    Path()
      ..moveTo(14.83, 14.83)
      ..lineTo(19.07, 19.07),
    Path()
      ..moveTo(9.17, 14.83)
      ..lineTo(4.93, 19.07),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 4)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Buoy rolls on the water';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.48 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
