import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HeartPulseIcon extends DrawIconBase {
  const HeartPulseIcon({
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
      ..moveTo(2, 9.5)
      ..arcToPoint(const Offset(11.591, 5.824),
          radius: const Radius.circular(5.5))
      ..arcToPoint(const Offset(12.409, 5.824),
          radius: const Radius.circular(0.56), clockwise: false)
      ..arcToPoint(const Offset(22, 9.5), radius: const Radius.circular(5.49))
      ..cubicTo(22, 11.79, 20.5, 13.5, 19, 15)
      ..lineTo(13.508, 20.313)
      ..arcToPoint(const Offset(10.508, 20.332),
          radius: const Radius.circular(2))
      ..lineTo(5, 15)
      ..cubicTo(3.5, 13.5, 2, 11.8, 2, 9.5),
    Path()
      ..moveTo(3.22, 13)
      ..lineTo(9.5, 13)
      ..lineTo(10, 12)
      ..lineTo(12, 16.5)
      ..lineTo(14, 9.5)
      ..lineTo(15.5, 13)
      ..lineTo(20.77, 13),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Heartbeat spikes';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12, 13);
    canvas.scale(1, 1 + .6 * pulse);
    canvas.translate(-12, -13);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
