import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListCheckIcon extends DrawIconBase {
  const ListCheckIcon({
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
      ..moveTo(16, 5)
      ..lineTo(3, 5),
    Path()
      ..moveTo(16, 12)
      ..lineTo(3, 12),
    Path()
      ..moveTo(11, 19)
      ..lineTo(3, 19),
    Path()
      ..moveTo(15, 18)
      ..lineTo(17, 20)
      ..lineTo(21, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Check mark pops beside the last row';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(18, 18);
    canvas.scale(1 + 0.32 * pulse);
    canvas.translate(-18, -18);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
