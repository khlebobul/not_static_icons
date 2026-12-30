import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PersonWalkingCaneIcon extends DrawIconBase {
  const PersonWalkingCaneIcon({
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
      ..moveTo(12, 21)
      ..lineTo(10.204, 15.931)
      ..arcToPoint(const Offset(9.511, 14.994),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7.951, 13.834)
      ..arcToPoint(const Offset(7.551, 12.941),
          radius: const Radius.circular(1))
      ..lineTo(8, 8),
    Path()
      ..moveTo(21, 21)
      ..lineTo(15, 12)
      ..lineTo(13.608, 12)
      ..arcToPoint(const Offset(11.912, 11.06),
          radius: const Radius.circular(2))
      ..lineTo(10.587, 8.94)
      ..arcToPoint(const Offset(8.893, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7.385, 8)
      ..arcToPoint(const Offset(6.642, 8.143),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5.206, 8.718)
      ..arcToPoint(const Offset(4.16, 9.68),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 12),
    Path()
      ..moveTo(3, 21)
      ..lineTo(5.035, 19.355)
      ..arcToPoint(const Offset(5.731, 18.233),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6.115, 16.5),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 4), radius: 1)),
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
