import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareTextIcon extends DrawIconBase {
  const SquareTextIcon({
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
      ..moveTo(7, 8)
      ..lineTo(15, 8),
    Path()
      ..moveTo(7, 12)
      ..lineTo(17, 12),
    Path()
      ..moveTo(7, 16)
      ..lineTo(13, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lines slide right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(1.6 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
