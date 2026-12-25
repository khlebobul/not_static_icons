import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListCollapseIcon extends DrawIconBase {
  const ListCollapseIcon({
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
      ..moveTo(10, 5)
      ..lineTo(21, 5),
    Path()
      ..moveTo(10, 12)
      ..lineTo(21, 12),
    Path()
      ..moveTo(10, 19)
      ..lineTo(21, 19),
    Path()
      ..moveTo(3, 10)
      ..lineTo(6, 7)
      ..lineTo(3, 4),
    Path()
      ..moveTo(3, 20)
      ..lineTo(6, 17)
      ..lineTo(3, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Chevrons nudge the list';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(1.7 * pulse, 0);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
