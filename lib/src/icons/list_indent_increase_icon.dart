import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListIndentIncreaseIcon extends DrawIconBase {
  const ListIndentIncreaseIcon({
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
      ..moveTo(21, 5)
      ..lineTo(11, 5),
    Path()
      ..moveTo(21, 12)
      ..lineTo(11, 12),
    Path()
      ..moveTo(21, 19)
      ..lineTo(11, 19),
    Path()
      ..moveTo(3, 8)
      ..lineTo(7, 12)
      ..lineTo(3, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow shifts to increase indentation';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(2 * pulse, 0);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
