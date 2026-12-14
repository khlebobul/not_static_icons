import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CaretsFromAxisHorizontalIcon extends DrawIconBase {
  const CaretsFromAxisHorizontalIcon({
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
      ..moveTo(16.703, 6.288)
      ..arcToPoint(const Offset(16, 8), radius: const Radius.circular(1))
      ..lineTo(8, 8)
      ..arcToPoint(const Offset(7.297, 6.288), radius: const Radius.circular(1))
      ..lineTo(11.288, 2.298)
      ..arcToPoint(const Offset(12.713, 2.297),
          radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(22, 12)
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
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Both sides move away from the axis';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, pulse * -0.75);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, pulse * 0.75);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
