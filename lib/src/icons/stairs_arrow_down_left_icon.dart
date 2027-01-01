import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StairsArrowDownLeftIcon extends DrawIconBase {
  const StairsArrowDownLeftIcon({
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
      ..moveTo(2, 21)
      ..lineTo(6, 21)
      ..arcToPoint(const Offset(7, 20),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(7, 17)
      ..arcToPoint(const Offset(8, 16), radius: const Radius.circular(1))
      ..lineTo(11, 16)
      ..arcToPoint(const Offset(12, 15),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(12, 12)
      ..arcToPoint(const Offset(13, 11), radius: const Radius.circular(1))
      ..lineTo(16, 11)
      ..arcToPoint(const Offset(17, 10),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(17, 7)
      ..arcToPoint(const Offset(18, 6), radius: const Radius.circular(1))
      ..lineTo(22, 6),
    Path()
      ..moveTo(3, 9)
      ..lineTo(9, 3),
    Path()
      ..moveTo(7, 9)
      ..lineTo(3, 9)
      ..lineTo(3, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow moves down and left';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(-pulse, pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
