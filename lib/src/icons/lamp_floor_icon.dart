import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LampFloorIcon extends DrawIconBase {
  const LampFloorIcon({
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
      ..moveTo(12, 10)
      ..lineTo(12, 22),
    Path()
      ..moveTo(17.929, 7.629)
      ..arcToPoint(const Offset(17, 9), radius: const Radius.circular(1))
      ..lineTo(7, 9)
      ..arcToPoint(const Offset(6.072, 7.629), radius: const Radius.circular(1))
      ..lineTo(8.072, 2.629)
      ..arcToPoint(const Offset(9, 2), radius: const Radius.circular(1))
      ..lineTo(15, 2)
      ..arcToPoint(const Offset(15.928, 2.629),
          radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(9, 22)
      ..lineTo(15, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lampshade swings from side to side';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 9);
    canvas.rotate(0.12 * wave);
    canvas.translate(-12, -9);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
