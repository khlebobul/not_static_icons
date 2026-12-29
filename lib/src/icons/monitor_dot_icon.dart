import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MonitorDotIcon extends DrawIconBase {
  const MonitorDotIcon({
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
      ..moveTo(22, 12.307)
      ..lineTo(22, 15)
      ..arcToPoint(const Offset(20, 17), radius: const Radius.circular(2))
      ..lineTo(4, 17)
      ..arcToPoint(const Offset(2, 15), radius: const Radius.circular(2))
      ..lineTo(2, 5)
      ..arcToPoint(const Offset(4, 3), radius: const Radius.circular(2))
      ..lineTo(12.693, 3),
    Path()
      ..moveTo(8, 21)
      ..lineTo(16, 21),
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 6), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Notification dot pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(19, 6);
    canvas.scale(1 - 0.44 * pulse);
    canvas.translate(-19, -6);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
