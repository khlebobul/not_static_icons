import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MousePointerBanIcon extends DrawIconBase {
  const MousePointerBanIcon({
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
      ..moveTo(2.034, 2.681)
      ..arcToPoint(const Offset(2.681, 2.034),
          radius: const Radius.circular(0.498))
      ..lineTo(11.681, 5.534)
      ..arcToPoint(const Offset(11.648, 6.478),
          radius: const Radius.circular(0.5))
      ..lineTo(8.204, 7.545)
      ..arcToPoint(const Offset(7.544, 8.205),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6.478, 11.648)
      ..arcToPoint(const Offset(5.534, 11.681),
          radius: const Radius.circular(0.5))
      ..close(),
    Path()..addOval(Rect.fromCircle(center: const Offset(16, 16), radius: 6)),
    Path()
      ..moveTo(11.8, 11.8)
      ..lineTo(20.2, 20.2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Ban mark contracts beside the pointer';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(16, 16);
    canvas.scale(1 - 0.22 * pulse);
    canvas.translate(-16, -16);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
