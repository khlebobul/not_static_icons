import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class EarbudsIcon extends DrawIconBase {
  const EarbudsIcon({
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
      ..moveTo(18, 3)
      ..arcToPoint(const Offset(14, 7),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(14, 19)
      ..arcToPoint(const Offset(18, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 11)
      ..arcToPoint(const Offset(21.75, 9.307),
          radius: const Radius.circular(5), clockwise: false)
      ..arcToPoint(const Offset(22, 8.646),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(22, 5.354)
      ..arcToPoint(const Offset(21.75, 4.693),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(18, 3),
          radius: const Radius.circular(5), clockwise: false),
    Path()
      ..moveTo(6, 3)
      ..arcToPoint(const Offset(10, 7), radius: const Radius.circular(4))
      ..lineTo(10, 19)
      ..arcToPoint(const Offset(6, 19), radius: const Radius.circular(2))
      ..lineTo(6, 11)
      ..arcToPoint(const Offset(2.25, 9.307), radius: const Radius.circular(5))
      ..arcToPoint(const Offset(2, 8.646), radius: const Radius.circular(1))
      ..lineTo(2, 5.354)
      ..arcToPoint(const Offset(2.25, 4.693), radius: const Radius.circular(1))
      ..arcToPoint(const Offset(6, 3), radius: const Radius.circular(5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Earbuds tip toward one another';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(16, 12);
    canvas.rotate(pulse * -0.12);
    canvas.translate(-16, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(8, 12);
    canvas.rotate(pulse * 0.12);
    canvas.translate(-8, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
