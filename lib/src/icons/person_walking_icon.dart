import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PersonWalkingIcon extends DrawIconBase {
  const PersonWalkingIcon({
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
      ..moveTo(17, 21)
      ..lineTo(15.226, 16.881)
      ..arcToPoint(const Offset(14.532, 16.031),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12.257, 14.447)
      ..arcToPoint(const Offset(11.517, 12.13),
          radius: const Radius.circular(2))
      ..lineTo(13, 8),
    Path()
      ..moveTo(6, 21)
      ..lineTo(8.429, 19.38)
      ..arcToPoint(const Offset(9.217, 18.349),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(9.659, 17.024),
    Path()
      ..moveTo(7, 12)
      ..lineTo(8.16, 9.68)
      ..arcToPoint(const Offset(9.206, 8.718), radius: const Radius.circular(2))
      ..lineTo(10.642, 8.143)
      ..arcToPoint(const Offset(11.385, 8), radius: const Radius.circular(2))
      ..lineTo(13.559, 8)
      ..arcToPoint(const Offset(15.456, 9.367),
          radius: const Radius.circular(2))
      ..lineTo(15.738, 10.214)
      ..arcToPoint(const Offset(16.741, 11.37),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 12),
    Path()..addOval(Rect.fromCircle(center: const Offset(14, 4), radius: 1)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Walker strides forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(1.2 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[3], Paint()..color = paint.color);
    canvas.restore();
  }
}
