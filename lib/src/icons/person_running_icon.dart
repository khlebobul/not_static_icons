import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PersonRunningIcon extends DrawIconBase {
  const PersonRunningIcon({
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
      ..moveTo(14, 21)
      ..lineTo(14, 17.401)
      ..arcToPoint(const Offset(13.143, 15.761),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(11.257, 14.447)
      ..arcToPoint(const Offset(10.517, 12.13),
          radius: const Radius.circular(2))
      ..lineTo(12, 8),
    Path()
      ..moveTo(19, 11)
      ..lineTo(16.827, 11)
      ..arcToPoint(const Offset(15.992, 10.55),
          radius: const Radius.circular(1))
      ..lineTo(14.904, 8.9)
      ..arcToPoint(const Offset(13.234, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(9.597, 8)
      ..arcToPoint(const Offset(8.112, 8.66),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 11),
    Path()
      ..moveTo(4, 19)
      ..lineTo(6.354, 19)
      ..arcToPoint(const Offset(8.079, 18.012),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8.659, 17.024),
    Path()..addOval(Rect.fromCircle(center: const Offset(13, 4), radius: 1)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Runner leans forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 12);
    canvas.skew(-0.17 * pulse, 0);
    canvas.translate(0, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[3], Paint()..color = paint.color);
    canvas.restore();
  }
}
