import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PartyPopperIcon extends DrawIconBase {
  const PartyPopperIcon({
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
      ..moveTo(10, 2.015)
      ..arcToPoint(const Offset(10.836, 5.231),
          radius: const Radius.circular(3)),
    Path()
      ..moveTo(14.53, 8.849)
      ..cubicTo(14.53, 8.051, 14.9, 7.253, 16.285, 7.253)
      ..cubicTo(17.411, 7.253, 18.14, 6.738, 18.14, 5.569)
      ..cubicTo(18.153, 2.948, 20.6, 2, 22, 2),
    Path()
      ..moveTo(15, 2)
      ..lineTo(15.01, 2),
    Path()
      ..moveTo(21, 16)
      ..lineTo(21.01, 16),
    Path()
      ..moveTo(22, 11.764)
      ..arcToPoint(const Offset(17.754, 12.011),
          radius: const Radius.circular(3), clockwise: false),
    Path()
      ..moveTo(22, 7)
      ..lineTo(22.01, 7),
    Path()
      ..moveTo(3.828, 15.828)
      ..lineTo(8.13, 20.13),
    Path()
      ..moveTo(5.46, 11.462)
      ..lineTo(12.461, 18.462),
    Path()
      ..moveTo(6, 3)
      ..lineTo(6.01, 3),
    Path()
      ..moveTo(6.591, 8.465)
      ..arcToPoint(const Offset(8.176, 8.216), radius: const Radius.circular(1))
      ..lineTo(15.771, 15.67)
      ..arcToPoint(const Offset(15.43, 17.316),
          radius: const Radius.circular(1))
      ..lineTo(3.296, 21.996)
      ..arcToPoint(const Offset(2, 20.713), radius: const Radius.circular(1))
      ..lineTo(6.54, 8.579)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Confetti scatters';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.045 * wave);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.restore();
  }
}
