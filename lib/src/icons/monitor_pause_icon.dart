import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MonitorPauseIcon extends DrawIconBase {
  const MonitorPauseIcon({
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
      ..moveTo(10, 13)
      ..lineTo(10, 7),
    Path()
      ..moveTo(14, 13)
      ..lineTo(14, 7),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 3, 20, 14), const Radius.circular(2))),
    Path()
      ..moveTo(12, 17)
      ..lineTo(12, 21),
    Path()
      ..moveTo(8, 21)
      ..lineTo(16, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pause bars move apart';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(-1.6 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(1.6 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
