import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GermOffIcon extends DrawIconBase {
  const GermOffIcon({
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
      ..moveTo(11, 2)
      ..lineTo(11.925, 3.848),
    Path()
      ..moveTo(13, 15)
      ..lineTo(13.01, 15),
    Path()
      ..moveTo(13.424, 7.768)
      ..arcToPoint(const Offset(16.232, 10.576),
          radius: const Radius.circular(2), largeArc: true),
    Path()
      ..moveTo(16, 21)
      ..lineTo(15, 18.528),
    Path()
      ..moveTo(16.988, 16.988)
      ..arcToPoint(const Offset(9, 20), radius: const Radius.circular(12))
      ..arcToPoint(const Offset(6.241, 10.829),
          radius: const Radius.circular(5))
      ..arcToPoint(const Offset(8.548, 8.549),
          radius: const Radius.circular(8.8), clockwise: false),
    Path()
      ..moveTo(19, 2)
      ..lineTo(18, 3.804),
    Path()
      ..moveTo(2, 19)
      ..lineTo(4.746, 17.627),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(22, 16)
      ..lineTo(19.526, 13.87)
      ..arcToPoint(const Offset(20.902, 10.084),
          radius: const Radius.circular(12), clockwise: false)
      ..arcToPoint(const Offset(10.589, 4.933),
          radius: const Radius.circular(6), clockwise: false),
    Path()
      ..moveTo(22, 5)
      ..lineTo(20.196, 6),
    Path()
      ..moveTo(3, 10)
      ..lineTo(5, 12),
    Path()
      ..moveTo(9, 16)
      ..lineTo(9.01, 16),
    Path()
      ..moveTo(9, 20)
      ..lineTo(9, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash pulses across the germ';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.drawPath(_paths[11], paint);
    canvas.drawPath(_paths[12], paint);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 - pulse * 0.09;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[7], paint);
    canvas.restore();
  }
}
