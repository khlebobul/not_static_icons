import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StethoscopeIcon extends DrawIconBase {
  const StethoscopeIcon({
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
      ..moveTo(11, 2)
      ..lineTo(11, 4),
    Path()
      ..moveTo(5, 2)
      ..lineTo(5, 4),
    Path()
      ..moveTo(5, 3)
      ..lineTo(4, 3)
      ..arcToPoint(const Offset(2, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 9)
      ..arcToPoint(const Offset(14, 9),
          radius: const Radius.circular(6), clockwise: false)
      ..lineTo(14, 5)
      ..arcToPoint(const Offset(12, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(11, 3),
    Path()
      ..moveTo(8, 15)
      ..arcToPoint(const Offset(20, 15),
          radius: const Radius.circular(6), clockwise: false)
      ..lineTo(20, 12),
    Path()..addOval(Rect.fromCircle(center: const Offset(20, 10), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Chest piece pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(20.0, 10.0);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-20.0, -10.0);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
