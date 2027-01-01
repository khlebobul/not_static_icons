import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SchoolIcon extends DrawIconBase {
  const SchoolIcon({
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
      ..lineTo(14, 18)
      ..arcToPoint(const Offset(10, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10, 21),
    Path()
      ..moveTo(18, 4.933)
      ..lineTo(18, 21),
    Path()
      ..moveTo(4, 6)
      ..lineTo(11.106, 2.21)
      ..arcToPoint(const Offset(12.894, 2.21), radius: const Radius.circular(2))
      ..lineTo(20, 6),
    Path()
      ..moveTo(6, 11)
      ..lineTo(2.48, 13.147)
      ..arcToPoint(const Offset(2, 14.001),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(2, 19)
      ..arcToPoint(const Offset(4, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 21)
      ..arcToPoint(const Offset(22, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 14)
      ..arcToPoint(const Offset(21.52, 13.147),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(18, 11),
    Path()
      ..moveTo(6, 4.933)
      ..lineTo(6, 21),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 9), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Window pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12.0, 9.0);
    canvas.scale(1 + 0.25 * pulse);
    canvas.translate(-12.0, -9.0);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
