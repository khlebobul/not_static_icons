import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CaretsFromAxisDashedVerticalIcon extends DrawIconBase {
  const CaretsFromAxisDashedVerticalIcon({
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
      ..moveTo(12, 14)
      ..lineTo(12, 16),
    Path()
      ..moveTo(12, 20)
      ..lineTo(12, 22),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 4),
    Path()
      ..moveTo(12, 8)
      ..lineTo(12, 10),
    Path()
      ..moveTo(17.712, 16.703)
      ..arcToPoint(const Offset(15.999, 16), radius: const Radius.circular(1))
      ..lineTo(15.999, 8)
      ..arcToPoint(const Offset(17.712, 7.297),
          radius: const Radius.circular(1))
      ..lineTo(21.702, 11.288)
      ..arcToPoint(const Offset(21.703, 12.712),
          radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(6.288, 16.703)
      ..arcToPoint(const Offset(8.001, 16),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(8.001, 8)
      ..arcToPoint(const Offset(6.288, 7.297),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(2.298, 11.288)
      ..arcToPoint(const Offset(2.297, 12.712),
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
    canvas.translate(pulse * -0.75, 0);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(pulse * 0.75, 0);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
