import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ProportionsIcon extends DrawIconBase {
  const ProportionsIcon({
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
          const Rect.fromLTWH(2, 4, 20, 16), const Radius.circular(2))),
    Path()
      ..moveTo(12, 9)
      ..lineTo(12, 20),
    Path()
      ..moveTo(2, 9)
      ..lineTo(15, 9)
      ..arcToPoint(const Offset(17, 11), radius: const Radius.circular(2))
      ..lineTo(17, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Inner frame shrinks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(2, 20);
    canvas.scale(1 - 0.2 * pulse);
    canvas.translate(-2, -20);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
