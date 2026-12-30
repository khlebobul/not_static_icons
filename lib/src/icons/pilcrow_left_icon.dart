import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PilcrowLeftIcon extends DrawIconBase {
  const PilcrowLeftIcon({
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
      ..moveTo(14, 3)
      ..lineTo(14, 14),
    Path()
      ..moveTo(14, 9)
      ..lineTo(11, 9)
      ..arcToPoint(const Offset(11, 3), radius: const Radius.circular(3))
      ..lineTo(20, 3),
    Path()
      ..moveTo(18, 3)
      ..lineTo(18, 14),
    Path()
      ..moveTo(22, 18)
      ..lineTo(2, 18)
      ..lineTo(6, 14),
    Path()
      ..moveTo(6, 22)
      ..lineTo(2, 18),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow points left';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(-0.5 * pulse, 0);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
