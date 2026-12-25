import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListFilterIcon extends DrawIconBase {
  const ListFilterIcon({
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
      ..moveTo(2, 5)
      ..lineTo(22, 5),
    Path()
      ..moveTo(6, 12)
      ..lineTo(18, 12),
    Path()
      ..moveTo(9, 19)
      ..lineTo(15, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Filter rows narrow toward the center';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 0);
    canvas.scale(1 - 0.3 * pulse, 1);
    canvas.translate(-12, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
