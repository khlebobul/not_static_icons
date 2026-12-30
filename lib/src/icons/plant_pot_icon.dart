import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PlantPotIcon extends DrawIconBase {
  const PlantPotIcon({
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
      ..moveTo(14, 8.536)
      ..lineTo(14, 6)
      ..arcToPoint(const Offset(18, 2), radius: const Radius.circular(4))
      ..lineTo(19.5, 2)
      ..arcToPoint(const Offset(20, 2.5), radius: const Radius.circular(0.5))
      ..lineTo(20, 4)
      ..arcToPoint(const Offset(16, 8), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(12, 12),
          radius: const Radius.circular(4), clockwise: false)
      ..arcToPoint(const Offset(4, 8), radius: const Radius.circular(5))
      ..arcToPoint(const Offset(12, 12), radius: const Radius.circular(5))
      ..cubicTo(12, 14, 13, 15, 13, 17),
    Path()
      ..moveTo(18, 17)
      ..lineTo(16.915, 20.58)
      ..arcToPoint(const Offset(15, 22), radius: const Radius.circular(2))
      ..lineTo(9.002, 22)
      ..arcToPoint(const Offset(7.089, 20.582),
          radius: const Radius.circular(2))
      ..lineTo(6, 17),
    Path()
      ..moveTo(5, 17)
      ..lineTo(19, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Leaves sway';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(13, 17);
    canvas.rotate(0.085 * wave);
    canvas.translate(-13, -17);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
