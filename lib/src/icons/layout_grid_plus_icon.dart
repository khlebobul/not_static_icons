import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LayoutGridPlusIcon extends DrawIconBase {
  const LayoutGridPlusIcon({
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
      ..moveTo(15, 18)
      ..lineTo(21, 18),
    Path()
      ..moveTo(18, 15)
      ..lineTo(18, 21),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(14, 3, 7, 7), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 14, 7, 7), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 7, 7), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus turns in the empty cell';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(18, 18);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-18, -18);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
