import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CaretsFromAxisDashedHorizontalIcon extends DrawIconBase {
  const CaretsFromAxisDashedHorizontalIcon({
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
      ..moveTo(7.298, 17.712)
      ..arcToPoint(const Offset(8, 16), radius: const Radius.circular(1))
      ..lineTo(16, 16)
      ..arcToPoint(const Offset(16.703, 17.712),
          radius: const Radius.circular(1))
      ..lineTo(12.712, 21.702)
      ..arcToPoint(const Offset(11.288, 21.703),
          radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(7.298, 6.288)
      ..arcToPoint(const Offset(8, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16, 8)
      ..arcToPoint(const Offset(16.703, 6.288),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(12.712, 2.298)
      ..arcToPoint(const Offset(11.288, 2.297),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Both sides move away from the axis';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, pulse * -0.75);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, pulse * 0.75);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
