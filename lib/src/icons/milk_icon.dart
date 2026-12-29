import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MilkIcon extends DrawIconBase {
  const MilkIcon({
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
      ..moveTo(8, 2)
      ..lineTo(16, 2),
    Path()
      ..moveTo(9, 2)
      ..lineTo(9, 4.789)
      ..arcToPoint(const Offset(8.328, 7.008), radius: const Radius.circular(4))
      ..lineTo(7.672, 7.992)
      ..arcToPoint(const Offset(7, 10.212),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(7, 20)
      ..arcToPoint(const Offset(9, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(15, 22)
      ..arcToPoint(const Offset(17, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 10.211)
      ..arcToPoint(const Offset(16.328, 7.992),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(15.672, 7.008)
      ..arcToPoint(const Offset(15, 4.788), radius: const Radius.circular(4))
      ..lineTo(15, 2),
    Path()
      ..moveTo(7, 15)
      ..arcToPoint(const Offset(12, 15), radius: const Radius.circular(6.47))
      ..arcToPoint(const Offset(17, 15),
          radius: const Radius.circular(6.47), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Milk level rises';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, -2.5 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
