import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GapVerticalIcon extends DrawIconBase {
  const GapVerticalIcon({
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
      ..moveTo(2, 12)
      ..lineTo(4, 12),
    Path()
      ..moveTo(8, 12)
      ..lineTo(10, 12),
    Path()
      ..moveTo(14, 12)
      ..lineTo(16, 12),
    Path()
      ..moveTo(20, 12)
      ..lineTo(22, 12),
    Path()
      ..moveTo(3, 21)
      ..lineTo(3, 18)
      ..arcToPoint(const Offset(5, 16), radius: const Radius.circular(2))
      ..lineTo(19, 16)
      ..arcToPoint(const Offset(21, 18), radius: const Radius.circular(2))
      ..lineTo(21, 21),
    Path()
      ..moveTo(3, 3)
      ..lineTo(3, 6)
      ..arcToPoint(const Offset(5, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 8)
      ..arcToPoint(const Offset(21, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 3),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Both sides move toward the axis';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, pulse * 0.85);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, pulse * -0.85);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
