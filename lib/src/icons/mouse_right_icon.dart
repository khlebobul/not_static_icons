import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MouseRightIcon extends DrawIconBase {
  const MouseRightIcon({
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
      ..moveTo(19, 10)
      ..lineTo(19, 15)
      ..arcToPoint(const Offset(5, 15), radius: const Radius.circular(7))
      ..lineTo(5, 9)
      ..cubicTo(5, 5.473, 7.608, 2.485, 11, 2),
    Path()..addOval(Rect.fromCircle(center: const Offset(17, 4), radius: 2)),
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
