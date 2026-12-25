import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LockOpenIcon extends DrawIconBase {
  const LockOpenIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 11, 18, 11), const Radius.circular(2))),
    Path()
      ..moveTo(7, 11)
      ..lineTo(7, 7)
      ..arcToPoint(const Offset(16.9, 6), radius: const Radius.circular(5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Open shackle swings outward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(7, 11);
    canvas.scale(1, 1 - 0.1 * pulse);
    canvas.rotate(-0.15 * pulse);
    canvas.translate(-7, -11);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
