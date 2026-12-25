import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LampWallUpIcon extends DrawIconBase {
  const LampWallUpIcon({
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
      ..moveTo(19.929, 9.629)
      ..arcToPoint(const Offset(19, 11), radius: const Radius.circular(1))
      ..lineTo(9, 11)
      ..arcToPoint(const Offset(8.072, 9.629), radius: const Radius.circular(1))
      ..lineTo(10.072, 4.629)
      ..arcToPoint(const Offset(11, 4), radius: const Radius.circular(1))
      ..lineTo(17, 4)
      ..arcToPoint(const Offset(17.928, 4.629),
          radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(6, 15)
      ..arcToPoint(const Offset(8, 17), radius: const Radius.circular(2))
      ..lineTo(8, 19)
      ..arcToPoint(const Offset(6, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(4, 20), radius: const Radius.circular(1))
      ..lineTo(4, 16)
      ..arcToPoint(const Offset(5, 15), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(8, 18)
      ..lineTo(12, 18)
      ..arcToPoint(const Offset(14, 16),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14, 11),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lampshade swings from side to side';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(14, 11);
    canvas.rotate(0.12 * wave);
    canvas.translate(-14, -11);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
