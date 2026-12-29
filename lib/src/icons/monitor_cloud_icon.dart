import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MonitorCloudIcon extends DrawIconBase {
  const MonitorCloudIcon({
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
      ..moveTo(11, 13)
      ..arcToPoint(const Offset(13.83, 9),
          radius: const Radius.circular(3), largeArc: true)
      ..lineTo(14, 9)
      ..arcToPoint(const Offset(14, 13), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(12, 17)
      ..lineTo(12, 21),
    Path()
      ..moveTo(8, 21)
      ..lineTo(16, 21),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 3, 20, 14), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cloud floats across the display';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(1.7 * wave, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
