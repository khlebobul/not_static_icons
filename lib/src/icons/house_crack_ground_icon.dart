import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HouseCrackGroundIcon extends DrawIconBase {
  const HouseCrackGroundIcon({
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
      ..moveTo(12, 16)
      ..lineTo(9.234, 17.76)
      ..arcToPoint(const Offset(9.167, 18.553),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(10.792, 20.017)
      ..arcToPoint(const Offset(10.741, 20.801),
          radius: const Radius.circular(0.5))
      ..lineTo(9, 22),
    Path()
      ..moveTo(12.961, 16.32)
      ..lineTo(14.176, 11.786)
      ..arcToPoint(const Offset(13.467, 10.558),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11.531, 10.038)
      ..arcToPoint(const Offset(10.304, 10.748),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9.154, 15.051),
    Path()
      ..moveTo(17.084, 17.34)
      ..arcToPoint(const Offset(15.926, 17.308),
          radius: const Radius.circular(2)),
    Path()
      ..moveTo(18.213, 17.033)
      ..lineTo(20.064, 10.119)
      ..arcToPoint(const Offset(19.832, 8.788),
          radius: const Radius.circular(1.6), clockwise: false)
      ..lineTo(15.657, 2.68)
      ..arcToPoint(const Offset(13.655, 2.142),
          radius: const Radius.circular(1.6), clockwise: false)
      ..lineTo(6.988, 5.342)
      ..arcToPoint(const Offset(6.123, 6.378),
          radius: const Radius.circular(1.6), clockwise: false)
      ..lineTo(3.816, 15),
    Path()
      ..moveTo(2, 15)
      ..lineTo(8.838, 15)
      ..arcToPoint(const Offset(9.154, 15.051),
          radius: const Radius.circular(1))
      ..lineTo(15.926, 17.308)
      ..arcToPoint(const Offset(17.084, 17.341),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'House trembles above the fault';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(.8 * wave, 0);
    canvas.translate(12, 16);
    canvas.rotate(.05 * wave);
    canvas.translate(-12, -16);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
