import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareDimensionsIcon extends DrawIconBase {
  const SquareDimensionsIcon({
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
      ..moveTo(12, 7)
      ..lineTo(7, 7)
      ..lineTo(7, 12),
    Path()
      ..moveTo(12, 17)
      ..lineTo(17, 17)
      ..lineTo(17, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Guides move inward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.26 * pulse);
    canvas.translate(-12.0, -12.0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
