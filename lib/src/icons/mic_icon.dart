import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MicIcon extends DrawIconBase {
  const MicIcon({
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
      ..moveTo(12, 19)
      ..lineTo(12, 22),
    Path()
      ..moveTo(19, 10)
      ..lineTo(19, 12)
      ..arcToPoint(const Offset(5, 12), radius: const Radius.circular(7))
      ..lineTo(5, 10),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(9, 2, 6, 13), const Radius.circular(3))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Capsule dips into the cradle';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, 1.4 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
