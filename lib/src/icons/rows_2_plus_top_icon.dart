import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Rows2PlusTopIcon extends DrawIconBase {
  const Rows2PlusTopIcon({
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
      ..moveTo(12, 2)
      ..lineTo(12, 8),
    Path()
      ..moveTo(18.464, 3)
      ..lineTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2))
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(5.535, 3),
    Path()
      ..moveTo(21, 12)
      ..lineTo(3, 12),
    Path()
      ..moveTo(9, 5)
      ..lineTo(15, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus moves down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 1.5 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
