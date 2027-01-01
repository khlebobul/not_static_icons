import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareBookmarkIcon extends DrawIconBase {
  const SquareBookmarkIcon({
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
      ..moveTo(11, 3)
      ..lineTo(11, 10.751)
      ..arcToPoint(const Offset(11.407, 10.946),
          radius: const Radius.circular(0.25), clockwise: false)
      ..lineTo(13.687, 9.112)
      ..arcToPoint(const Offset(14.314, 9.112),
          radius: const Radius.circular(0.5))
      ..lineTo(16.594, 10.946)
      ..arcToPoint(const Offset(17, 10.751),
          radius: const Radius.circular(0.25), clockwise: false)
      ..lineTo(17, 3),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Bookmark extends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12.0, 3.0);
    canvas.scale(1, 1 + 0.32 * pulse);
    canvas.translate(-12.0, -3.0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
