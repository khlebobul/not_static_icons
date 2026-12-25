import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LockKeyholeIcon extends DrawIconBase {
  const LockKeyholeIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 16), radius: 1)),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 10, 18, 12), const Radius.circular(2))),
    Path()
      ..moveTo(7, 10)
      ..lineTo(7, 7)
      ..arcToPoint(const Offset(17, 7), radius: const Radius.circular(5))
      ..lineTo(17, 10),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Shackle presses into the lock';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, 10);
    canvas.scale(1, 1 - 0.25 * pulse);
    canvas.translate(0, -10);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
