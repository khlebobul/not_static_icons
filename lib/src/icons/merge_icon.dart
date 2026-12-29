import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MergeIcon extends DrawIconBase {
  const MergeIcon({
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
      ..moveTo(8, 6)
      ..lineTo(12, 2)
      ..lineTo(16, 6),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 12.3)
      ..arcToPoint(const Offset(10.828, 15.172),
          radius: const Radius.circular(4))
      ..lineTo(4, 22),
    Path()
      ..moveTo(20, 22)
      ..lineTo(15, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Right branch slides into the junction';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(-2 * pulse, -2 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
