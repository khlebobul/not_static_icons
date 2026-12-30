import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PillBottleIcon extends DrawIconBase {
  const PillBottleIcon({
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
      ..moveTo(18, 11)
      ..lineTo(14, 11)
      ..arcToPoint(const Offset(13, 12),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(13, 17)
      ..arcToPoint(const Offset(14, 18),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(18, 18),
    Path()
      ..moveTo(6, 7)
      ..lineTo(6, 20)
      ..arcToPoint(const Offset(8, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16, 22)
      ..arcToPoint(const Offset(18, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 7),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(4, 2, 16, 5), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cap lifts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, -0.5 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
