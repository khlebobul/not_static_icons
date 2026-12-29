import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MouseLeftIcon extends DrawIconBase {
  const MouseLeftIcon({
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
      ..moveTo(12, 7.318)
      ..lineTo(12, 10),
    Path()
      ..moveTo(5, 10)
      ..lineTo(5, 15)
      ..arcToPoint(const Offset(19, 15),
          radius: const Radius.circular(7), clockwise: false)
      ..lineTo(19, 9)
      ..cubicTo(19, 5.473, 16.392, 2.485, 13, 2),
    Path()..addOval(Rect.fromCircle(center: const Offset(7, 4), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pressed button dips';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, 1.7 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
