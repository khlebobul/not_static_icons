import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HandCoinsIcon extends DrawIconBase {
  const HandCoinsIcon({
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
      ..moveTo(11, 15)
      ..lineTo(13, 15)
      ..arcToPoint(const Offset(13, 11),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(10, 11)
      ..cubicTo(9.4, 11, 8.9, 11.2, 8.6, 11.6)
      ..lineTo(3, 17),
    Path()
      ..moveTo(7, 21)
      ..lineTo(8.6, 19.6)
      ..cubicTo(8.9, 19.2, 9.4, 19, 10, 19)
      ..lineTo(14, 19)
      ..cubicTo(15.1, 19, 16.1, 18.6, 16.8, 17.8)
      ..lineTo(21.4, 13.4)
      ..arcToPoint(const Offset(18.65, 10.49),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14.45, 14.39),
    Path()
      ..moveTo(2, 16)
      ..lineTo(8, 22),
    Path()..addOval(Rect.fromCircle(center: const Offset(16, 9), radius: 2.9)),
    Path()..addOval(Rect.fromCircle(center: const Offset(6, 5), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Coins tumble into the palm';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(2 * pulse, 2.3 * pulse);
    canvas.translate(6, 5);
    canvas.scale(1 - .5 * pulse, 1);
    canvas.translate(-6, -5);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, -2 * pulse);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
