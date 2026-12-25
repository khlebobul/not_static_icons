import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListIndentDecreaseIcon extends DrawIconBase {
  const ListIndentDecreaseIcon({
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
      ..moveTo(7, 8)
      ..lineTo(3, 12)
      ..lineTo(7, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow shifts to decrease indentation';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(-1.5 * pulse, 0);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
