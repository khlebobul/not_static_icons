import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StoreIcon extends DrawIconBase {
  const StoreIcon({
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
      ..moveTo(15, 21)
      ..lineTo(15, 16)
      ..arcToPoint(const Offset(14, 15),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(10, 15)
      ..arcToPoint(const Offset(9, 16),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9, 21),
    Path()
      ..moveTo(17.774, 10.31)
      ..arcToPoint(const Offset(16.225, 10.31),
          radius: const Radius.circular(1.12), clockwise: false)
      ..arcToPoint(const Offset(12.774, 10.31),
          radius: const Radius.circular(2.5))
      ..arcToPoint(const Offset(11.226, 10.31),
          radius: const Radius.circular(1.12), clockwise: false)
      ..arcToPoint(const Offset(7.774, 10.31),
          radius: const Radius.circular(2.5))
      ..arcToPoint(const Offset(6.225, 10.31),
          radius: const Radius.circular(1.12), clockwise: false)
      ..arcToPoint(const Offset(2.455, 7.062),
          radius: const Radius.circular(2.5))
      ..lineTo(5.344, 2.878)
      ..arcToPoint(const Offset(7, 2), radius: const Radius.circular(2))
      ..lineTo(17, 2)
      ..arcToPoint(const Offset(18.653, 2.873),
          radius: const Radius.circular(2))
      ..lineTo(21.548, 7.065)
      ..arcToPoint(const Offset(17.774, 10.309),
          radius: const Radius.circular(2.5)),
    Path()
      ..moveTo(4, 10.95)
      ..lineTo(4, 19)
      ..arcToPoint(const Offset(6, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 21)
      ..arcToPoint(const Offset(20, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 10.95),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Awning lifts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12.0, 3.0);
    canvas.scale(1, 1 - 0.21 * pulse);
    canvas.translate(-12.0, -3.0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
