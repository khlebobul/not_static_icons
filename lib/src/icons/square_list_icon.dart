import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareListIcon extends DrawIconBase {
  const SquareListIcon({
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
      ..moveTo(12, 12)
      ..lineTo(16, 12),
    Path()
      ..moveTo(12, 16)
      ..lineTo(16, 16),
    Path()
      ..moveTo(12, 8)
      ..lineTo(16, 8),
    Path()
      ..moveTo(8, 12)
      ..lineTo(8.01, 12),
    Path()
      ..moveTo(8, 16)
      ..lineTo(8.01, 16),
    Path()
      ..moveTo(8, 8)
      ..lineTo(8.01, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lines slide right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(1.6 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
