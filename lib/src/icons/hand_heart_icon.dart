import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HandHeartIcon extends DrawIconBase {
  const HandHeartIcon({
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
      ..moveTo(11, 14)
      ..lineTo(13, 14)
      ..arcToPoint(const Offset(13, 10),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10, 10)
      ..cubicTo(9.4, 10, 8.9, 10.2, 8.6, 10.6)
      ..lineTo(3, 16),
    Path()
      ..moveTo(14.45, 13.39)
      ..lineTo(19.5, 8.696)
      ..cubicTo(20.196, 8, 21, 6.85, 21, 5.75)
      ..arcToPoint(const Offset(16.203, 3.913),
          radius: const Radius.circular(2.75), clockwise: false)
      ..arcToPoint(const Offset(15.797, 3.913),
          radius: const Radius.circular(0.276))
      ..arcToPoint(const Offset(11, 5.75),
          radius: const Radius.circular(2.75), clockwise: false)
      ..cubicTo(11, 6.95, 11.802, 7.998, 12.5, 8.696)
      ..lineTo(16, 11.95),
    Path()
      ..moveTo(2, 15)
      ..lineTo(8, 21),
    Path()
      ..moveTo(7, 20)
      ..lineTo(8.6, 18.6)
      ..cubicTo(8.9, 18.2, 9.4, 18, 10, 18)
      ..lineTo(14, 18)
      ..cubicTo(15.1, 18, 16.1, 17.6, 16.8, 16.8)
      ..lineTo(21.4, 12.4)
      ..arcToPoint(const Offset(18.65, 9.49),
          radius: const Radius.circular(1), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Heart beats in the palm';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(16, 12);
    canvas.scale(1 + 0.14 * pulse);
    canvas.translate(-16, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
