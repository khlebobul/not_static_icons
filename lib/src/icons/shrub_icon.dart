import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShrubIcon extends DrawIconBase {
  const ShrubIcon({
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
      ..moveTo(12, 22)
      ..lineTo(12, 16.828)
      ..arcToPoint(const Offset(11.414, 15.414),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(9.5, 13.5),
    Path()
      ..moveTo(14.5, 14.5)
      ..lineTo(12, 17),
    Path()
      ..moveTo(17, 8.8)
      ..arcToPoint(const Offset(13.8, 20), radius: const Radius.circular(6))
      ..lineTo(10, 20)
      ..arcToPoint(const Offset(7, 8), radius: const Radius.circular(6.5))
      ..arcToPoint(const Offset(17, 8), radius: const Radius.circular(5))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Branches sway';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12.0, 15.0);
    canvas.rotate(0.07 * wave);
    canvas.translate(-12.0, -15.0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
