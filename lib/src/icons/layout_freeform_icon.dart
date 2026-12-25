import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LayoutFreeformIcon extends DrawIconBase {
  const LayoutFreeformIcon({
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
          const Rect.fromLTWH(3, 3, 7, 7), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(14, 4, 7, 7), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(4, 14, 7, 7), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Loose panels snap into alignment';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(0, -1 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(-1 * pulse, 0);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
