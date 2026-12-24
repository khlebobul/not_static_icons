import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class InspectionPanelIcon extends DrawIconBase {
  const InspectionPanelIcon({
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
      ..moveTo(7, 7)
      ..lineTo(7.01, 7),
    Path()
      ..moveTo(17, 7)
      ..lineTo(17.01, 7),
    Path()
      ..moveTo(7, 17)
      ..lineTo(7.01, 17),
    Path()
      ..moveTo(17, 17)
      ..lineTo(17.01, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Four fasteners move toward the center';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
