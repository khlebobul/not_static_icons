import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BuildingComplexPlusIcon extends DrawIconBase {
  const BuildingComplexPlusIcon({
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
      ..moveTo(10, 12)
      ..lineTo(14, 12),
    Path()
      ..moveTo(10, 21)
      ..lineTo(10, 18)
      ..arcToPoint(const Offset(13.05, 16.298),
          radius: const Radius.circular(2)),
    Path()
      ..moveTo(10, 8)
      ..lineTo(14, 8),
    Path()
      ..moveTo(16, 19)
      ..lineTo(22, 19),
    Path()
      ..moveTo(18, 7)
      ..lineTo(20, 7)
      ..arcToPoint(const Offset(22, 9), radius: const Radius.circular(2))
      ..lineTo(22, 13.355),
    Path()
      ..moveTo(19, 16)
      ..lineTo(19, 22),
    Path()
      ..moveTo(6, 10)
      ..lineTo(4, 10)
      ..arcToPoint(const Offset(2, 12),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 19)
      ..arcToPoint(const Offset(4, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12.535, 21),
    Path()
      ..moveTo(6, 21)
      ..lineTo(6, 5)
      ..arcToPoint(const Offset(8, 3), radius: const Radius.circular(2))
      ..lineTo(16, 3)
      ..arcToPoint(const Offset(18, 5), radius: const Radius.circular(2))
      ..lineTo(18, 12.126),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.save();
    canvas.translate(19, 19);
    final scale = 1 + pulse * 0.14;
    canvas.scale(scale);
    canvas.translate(-19, -19);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
