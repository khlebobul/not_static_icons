import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListFilterPlusIcon extends DrawIconBase {
  const ListFilterPlusIcon({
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
      ..moveTo(12, 5)
      ..lineTo(2, 5),
    Path()
      ..moveTo(6, 12)
      ..lineTo(18, 12),
    Path()
      ..moveTo(9, 19)
      ..lineTo(15, 19),
    Path()
      ..moveTo(16, 5)
      ..lineTo(22, 5),
    Path()
      ..moveTo(19, 8)
      ..lineTo(19, 2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus turns above the filter';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(19, 5);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-19, -5);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
