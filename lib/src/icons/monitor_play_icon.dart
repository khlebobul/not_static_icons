import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MonitorPlayIcon extends DrawIconBase {
  const MonitorPlayIcon({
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
      ..moveTo(15.033, 9.44)
      ..arcToPoint(const Offset(15.033, 10.56),
          radius: const Radius.circular(0.647))
      ..lineTo(10.968, 12.912)
      ..arcToPoint(const Offset(10, 12.352),
          radius: const Radius.circular(0.645))
      ..lineTo(10, 7.648)
      ..arcToPoint(const Offset(10.967, 7.088),
          radius: const Radius.circular(0.645))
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
  String get animationDescription => 'Play button nudges forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(2 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
