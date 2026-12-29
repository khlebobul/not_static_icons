import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MousePointerClickIcon extends DrawIconBase {
  const MousePointerClickIcon({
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
      ..moveTo(14, 4.1)
      ..lineTo(12, 6),
    Path()
      ..moveTo(5.1, 8)
      ..lineTo(2.2, 7.2),
    Path()
      ..moveTo(6, 12)
      ..lineTo(4.1, 14),
    Path()
      ..moveTo(7.2, 2.2)
      ..lineTo(8, 5.1),
    Path()
      ..moveTo(9.037, 9.69)
      ..arcToPoint(const Offset(9.69, 9.037),
          radius: const Radius.circular(0.498))
      ..lineTo(20.69, 13.537)
      ..arcToPoint(const Offset(20.616, 14.486),
          radius: const Radius.circular(0.5))
      ..lineTo(16.267, 15.527)
      ..arcToPoint(const Offset(15.527, 16.266),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14.487, 20.616)
      ..arcToPoint(const Offset(13.537, 20.69),
          radius: const Radius.circular(0.5))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pointer taps the click marks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(-2 * pulse, -2 * pulse);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
