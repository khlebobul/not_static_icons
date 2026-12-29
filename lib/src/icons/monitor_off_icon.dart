import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MonitorOffIcon extends DrawIconBase {
  const MonitorOffIcon({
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
      ..moveTo(17, 17)
      ..lineTo(4, 17)
      ..arcToPoint(const Offset(2, 15), radius: const Radius.circular(2))
      ..lineTo(2, 5)
      ..arcToPoint(const Offset(3.184, 3.174),
          radius: const Radius.circular(2)),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(8, 21)
      ..lineTo(16, 21),
    Path()
      ..moveTo(8.656, 3)
      ..lineTo(20, 3)
      ..arcToPoint(const Offset(22, 5), radius: const Radius.circular(2))
      ..lineTo(22, 15)
      ..arcToPoint(const Offset(21.707, 16.042),
          radius: const Radius.circular(2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
