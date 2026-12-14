import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CaretsToAxisDashedVerticalIcon extends DrawIconBase {
  const CaretsToAxisDashedVerticalIcon({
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
      ..moveTo(20.288, 16.703)
      ..arcToPoint(const Offset(22, 16),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(22, 8)
      ..arcToPoint(const Offset(20.288, 7.297),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16.298, 11.288)
      ..arcToPoint(const Offset(16.297, 12.712),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(3.712, 16.703)
      ..arcToPoint(const Offset(2, 16), radius: const Radius.circular(1))
      ..lineTo(2, 8)
      ..arcToPoint(const Offset(3.712, 7.297), radius: const Radius.circular(1))
      ..lineTo(7.702, 11.288)
      ..arcToPoint(const Offset(7.703, 12.712),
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
    canvas.translate(pulse * 0.85, 0);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(pulse * -0.85, 0);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
