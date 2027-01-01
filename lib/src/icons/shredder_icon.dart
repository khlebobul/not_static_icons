import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShredderIcon extends DrawIconBase {
  const ShredderIcon({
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
      ..moveTo(4, 13)
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(6, 2), radius: const Radius.circular(2))
      ..lineTo(14, 2)
      ..arcToPoint(const Offset(15.706, 2.706),
          radius: const Radius.circular(2.4))
      ..lineTo(19.294, 6.294)
      ..arcToPoint(const Offset(20, 8), radius: const Radius.circular(2.4))
      ..lineTo(20, 13),
    Path()
      ..moveTo(14, 2)
      ..lineTo(14, 7)
      ..arcToPoint(const Offset(15, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(20, 8),
    Path()
      ..moveTo(10, 22)
      ..lineTo(10, 17),
    Path()
      ..moveTo(14, 19)
      ..lineTo(14, 17),
    Path()
      ..moveTo(18, 20)
      ..lineTo(18, 17),
    Path()
      ..moveTo(2, 13)
      ..lineTo(22, 13),
    Path()
      ..moveTo(6, 20)
      ..lineTo(6, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Paper feeds down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(12.0, 13.0);
    canvas.scale(1, 1 - 0.35 * pulse);
    canvas.translate(-12.0, -13.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
