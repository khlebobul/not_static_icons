import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CaretsToAxisDashedHorizontalIcon extends DrawIconBase {
  const CaretsToAxisDashedHorizontalIcon({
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
      ..moveTo(10, 12)
      ..lineTo(8, 12),
    Path()
      ..moveTo(16, 12)
      ..lineTo(14, 12),
    Path()
      ..moveTo(22, 12)
      ..lineTo(20, 12),
    Path()
      ..moveTo(4, 12)
      ..lineTo(2, 12),
    Path()
      ..moveTo(7.298, 20.288)
      ..arcToPoint(const Offset(8, 22),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16, 22)
      ..arcToPoint(const Offset(16.703, 20.288),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(12.712, 16.298)
      ..arcToPoint(const Offset(11.288, 16.297),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(7.298, 3.712)
      ..arcToPoint(const Offset(8, 2), radius: const Radius.circular(1))
      ..lineTo(16, 2)
      ..arcToPoint(const Offset(16.703, 3.712),
          radius: const Radius.circular(1))
      ..lineTo(12.712, 7.702)
      ..arcToPoint(const Offset(11.288, 7.703),
          radius: const Radius.circular(1))
      ..close(),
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
