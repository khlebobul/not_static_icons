import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SkullIcon extends DrawIconBase {
  const SkullIcon({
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
      ..moveTo(12.5, 17)
      ..lineTo(12, 16)
      ..lineTo(11.5, 17)
      ..close(),
    Path()
      ..moveTo(15, 22)
      ..arcToPoint(const Offset(16, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16, 20)
      ..arcToPoint(const Offset(17.56, 16.75),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(6.44, 16.75),
          radius: const Radius.circular(8), largeArc: true, clockwise: false)
      ..arcToPoint(const Offset(8, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 21)
      ..arcToPoint(const Offset(9, 22),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()..addOval(Rect.fromCircle(center: const Offset(15, 12), radius: 1)),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 12), radius: 1)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Eyes narrow';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.26 * pulse);
    canvas.translate(-12.0, -12.0);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
