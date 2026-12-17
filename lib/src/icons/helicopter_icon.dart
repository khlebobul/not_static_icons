import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HelicopterIcon extends DrawIconBase {
  const HelicopterIcon({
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
      ..moveTo(11, 17)
      ..lineTo(11, 21),
    Path()
      ..moveTo(14, 3)
      ..lineTo(14, 11)
      ..arcToPoint(const Offset(16, 13),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21.865, 13),
    Path()
      ..moveTo(17, 17)
      ..lineTo(17, 21),
    Path()
      ..moveTo(18, 17)
      ..arcToPoint(const Offset(22, 13),
          radius: const Radius.circular(4), clockwise: false)
      ..arcToPoint(const Offset(14, 7),
          radius: const Radius.elliptical(8, 6), clockwise: false)
      ..arcToPoint(const Offset(8, 12),
          radius: const Radius.elliptical(6, 5), clockwise: false)
      ..lineTo(8, 15)
      ..arcToPoint(const Offset(10, 17),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(2, 10)
      ..lineTo(2, 15),
    Path()
      ..moveTo(6, 3)
      ..lineTo(22, 3),
    Path()
      ..moveTo(7, 21)
      ..lineTo(21, 21),
    Path()
      ..moveTo(8, 13)
      ..lineTo(2, 13),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Main rotor spins above the cabin';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.save();
    canvas.translate(14, 3);
    canvas.scale(1 - 1.94 * wave * wave, 1);
    canvas.translate(-14, -3);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
