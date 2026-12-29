import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MonitorSmartphoneIcon extends DrawIconBase {
  const MonitorSmartphoneIcon({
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
      ..moveTo(10, 14)
      ..lineTo(10, 18),
    Path()
      ..moveTo(18, 5)
      ..arcToPoint(const Offset(16, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 3)
      ..arcToPoint(const Offset(2, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 12)
      ..arcToPoint(const Offset(4, 14),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(11, 14),
    Path()
      ..moveTo(7, 18)
      ..lineTo(11, 18),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(15, 9, 7, 12), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Phone rises beside the monitor';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -2 * pulse);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
