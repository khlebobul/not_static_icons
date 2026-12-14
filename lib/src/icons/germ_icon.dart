import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GermIcon extends DrawIconBase {
  const GermIcon({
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
      ..moveTo(16, 21)
      ..lineTo(15, 18.528),
    Path()
      ..moveTo(19, 2)
      ..lineTo(18, 3.804),
    Path()
      ..moveTo(2, 19)
      ..lineTo(4.746, 17.627),
    Path()
      ..moveTo(22, 16)
      ..lineTo(19.526, 13.87),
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
    Path()
      ..moveTo(9.33, 7.035)
      ..cubicTo(8.82, 8.513, 7.544, 9.965, 6.24, 10.829)
      ..arcToPoint(const Offset(9, 20),
          radius: const Radius.circular(5), clockwise: false)
      ..arcToPoint(const Offset(20.902, 10.084),
          radius: const Radius.circular(12.1), clockwise: false)
      ..arcToPoint(const Offset(9.33, 7.035),
          radius: const Radius.circular(6), clockwise: false),
    Path()..addOval(Rect.fromCircle(center: const Offset(15, 9), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Germ wobbles';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(pulse * 0.07);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.drawPath(_paths[11], paint);
    canvas.restore();
  }
}
