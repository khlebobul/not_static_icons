import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareActivityIcon extends DrawIconBase {
  const SquareActivityIcon({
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
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
    Path()
      ..moveTo(17, 12)
      ..lineTo(15, 12)
      ..lineTo(13, 17)
      ..lineTo(11, 7)
      ..lineTo(9, 12)
      ..lineTo(7, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Wave peaks rise';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1, 1 + 0.25 * pulse);
    canvas.translate(-12.0, -12.0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
