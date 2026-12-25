import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListChevronsUpDownIcon extends DrawIconBase {
  const ListChevronsUpDownIcon({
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
      ..moveTo(3, 5)
      ..lineTo(11, 5),
    Path()
      ..moveTo(3, 12)
      ..lineTo(11, 12),
    Path()
      ..moveTo(3, 19)
      ..lineTo(11, 19),
    Path()
      ..moveTo(15, 8)
      ..lineTo(18, 5)
      ..lineTo(21, 8),
    Path()
      ..moveTo(15, 16)
      ..lineTo(18, 19)
      ..lineTo(21, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Chevrons move apart';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -2.4 * pulse);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, 2.4 * pulse);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
