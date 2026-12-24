import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class JoystickIcon extends DrawIconBase {
  const JoystickIcon({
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
      ..moveTo(21, 17)
      ..arcToPoint(const Offset(19, 15),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 15)
      ..arcToPoint(const Offset(3, 17),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 21)
      ..arcToPoint(const Offset(21, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(6, 15)
      ..lineTo(6, 13),
    Path()
      ..moveTo(12, 15)
      ..lineTo(12, 9),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 6), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Stick tilts from side to side';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 15);
    canvas.rotate(0.42 * wave);
    canvas.translate(-12, -15);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
