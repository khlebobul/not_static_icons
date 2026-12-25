import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListSortDescendingIcon extends DrawIconBase {
  const ListSortDescendingIcon({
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
      ..moveTo(15, 12)
      ..lineTo(3, 12),
    Path()
      ..moveTo(3, 5)
      ..lineTo(21, 5),
    Path()
      ..moveTo(9, 19)
      ..lineTo(3, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription =>
      'Shortest row grows to match the middle row';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(3, 12);
    canvas.scale(1 + pulse, 1);
    canvas.translate(-3, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
