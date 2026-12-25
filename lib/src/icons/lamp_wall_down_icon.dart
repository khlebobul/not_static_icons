import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LampWallDownIcon extends DrawIconBase {
  const LampWallDownIcon({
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
      ..moveTo(19.929, 18.629)
      ..arcToPoint(const Offset(19, 20), radius: const Radius.circular(1))
      ..lineTo(9, 20)
      ..arcToPoint(const Offset(8.072, 18.629),
          radius: const Radius.circular(1))
      ..lineTo(10.072, 13.629)
      ..arcToPoint(const Offset(11, 13), radius: const Radius.circular(1))
      ..lineTo(17, 13)
      ..arcToPoint(const Offset(17.928, 13.629),
          radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(6, 3)
      ..arcToPoint(const Offset(8, 5), radius: const Radius.circular(2))
      ..lineTo(8, 7)
      ..arcToPoint(const Offset(6, 9), radius: const Radius.circular(2))
      ..lineTo(5, 9)
      ..arcToPoint(const Offset(4, 8), radius: const Radius.circular(1))
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(8, 6)
      ..lineTo(12, 6)
      ..arcToPoint(const Offset(14, 8), radius: const Radius.circular(2))
      ..lineTo(14, 13),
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
    canvas.translate(14, 13);
    canvas.rotate(0.12 * wave);
    canvas.translate(-14, -13);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
