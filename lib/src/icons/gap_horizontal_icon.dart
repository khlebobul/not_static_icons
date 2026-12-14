import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GapHorizontalIcon extends DrawIconBase {
  const GapHorizontalIcon({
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
      ..lineTo(12, 4),
    Path()
      ..moveTo(12, 8)
      ..lineTo(12, 10),
    Path()
      ..moveTo(12, 14)
      ..lineTo(12, 16),
    Path()
      ..moveTo(12, 20)
      ..lineTo(12, 22),
    Path()
      ..moveTo(21, 3)
      ..lineTo(18, 3)
      ..arcToPoint(const Offset(16, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16, 19)
      ..arcToPoint(const Offset(18, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 21),
    Path()
      ..moveTo(3, 3)
      ..lineTo(6, 3)
      ..arcToPoint(const Offset(8, 5), radius: const Radius.circular(2))
      ..lineTo(8, 19)
      ..arcToPoint(const Offset(6, 21), radius: const Radius.circular(2))
      ..lineTo(3, 21),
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
    canvas.translate(pulse * 0.85, 0);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(pulse * -0.85, 0);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
