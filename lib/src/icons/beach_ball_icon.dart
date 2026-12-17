import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BeachBallIcon extends DrawIconBase {
  const BeachBallIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
    Path()
      ..moveTo(19.07, 4.93)
      ..arcToPoint(const Offset(4.93, 19.07),
          radius: const Radius.elliptical(10, 4),
          rotation: 135,
          clockwise: false)
      ..arcToPoint(const Offset(19.07, 4.93),
          radius: const Radius.elliptical(10, 4),
          rotation: 135,
          clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Beach ball panels spin';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(2 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
