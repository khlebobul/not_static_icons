import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PanelRightCloseIcon extends DrawIconBase {
  const PanelRightCloseIcon({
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
      ..moveTo(15, 3)
      ..lineTo(15, 21),
    Path()
      ..moveTo(8, 9)
      ..lineTo(11, 12)
      ..lineTo(8, 15),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Chevron slides right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(2 * pulse, 0);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
