import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MonitorActivityIcon extends DrawIconBase {
  const MonitorActivityIcon({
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
      ..moveTo(12, 17)
      ..lineTo(12, 21),
    Path()
      ..moveTo(18, 10)
      ..lineTo(15.685, 10)
      ..arcToPoint(const Offset(14.753, 10.64),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(13.966, 12.674)
      ..arcToPoint(const Offset(13.034, 12.674),
          radius: const Radius.circular(0.5))
      ..lineTo(10.966, 7.326)
      ..arcToPoint(const Offset(10.034, 7.326),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(9.247, 9.361)
      ..arcToPoint(const Offset(8.315, 10), radius: const Radius.circular(1))
      ..lineTo(6, 10),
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
  String get animationDescription => 'Signal flattens between beats';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, 10);
    canvas.scale(1, 1 - 0.6 * pulse);
    canvas.translate(0, -10);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
