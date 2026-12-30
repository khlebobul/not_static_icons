import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PersonWalkingStickIcon extends DrawIconBase {
  const PersonWalkingStickIcon({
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
      ..moveTo(15, 21)
      ..lineTo(13.226, 16.881)
      ..arcToPoint(const Offset(12.532, 16.031),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10.257, 14.447)
      ..arcToPoint(const Offset(9.517, 12.13), radius: const Radius.circular(2))
      ..lineTo(11, 8),
    Path()
      ..moveTo(19, 21)
      ..lineTo(19, 12),
    Path()
      ..moveTo(4, 21)
      ..lineTo(6.429, 19.38)
      ..arcToPoint(const Offset(7.217, 18.349),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7.659, 17.024),
    Path()
      ..moveTo(5, 12)
      ..lineTo(6.16, 9.68)
      ..arcToPoint(const Offset(7.206, 8.718), radius: const Radius.circular(2))
      ..lineTo(8.642, 8.143)
      ..arcToPoint(const Offset(9.385, 8), radius: const Radius.circular(2))
      ..lineTo(11.764, 8)
      ..arcToPoint(const Offset(13.553, 9.106),
          radius: const Radius.circular(2))
      ..lineTo(14.589, 11.177)
      ..arcToPoint(const Offset(15.892, 12.223),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 13),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 4), radius: 1)),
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
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[4], Paint()..color = paint.color);
    canvas.restore();
  }
}
