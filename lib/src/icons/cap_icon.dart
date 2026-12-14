import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CapIcon extends DrawIconBase {
  const CapIcon({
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
      ..moveTo(11.04, 4.017)
      ..arcToPoint(const Offset(8.409, 15.118),
          radius: const Radius.circular(12), clockwise: false),
    Path()
      ..moveTo(5, 16)
      ..cubicTo(8.298, 16, 11, 13, 15, 13)
      ..arcToPoint(const Offset(21.81, 16.799),
          radius: const Radius.circular(8))
      ..arcToPoint(const Offset(22, 17.5), radius: const Radius.circular(1.33))
      ..arcToPoint(const Offset(21.5, 18), radius: const Radius.circular(0.5))
      ..cubicTo(20.768, 18.001, 19.46, 16.996, 18, 17)
      ..cubicTo(14.995, 17.008, 12.803, 19.982, 10, 20)
      ..cubicTo(7.239, 20, 5, 18.21, 5, 16)
      ..cubicTo(3.5, 16, 2.457, 15.336, 2.287, 14.7)
      ..arcToPoint(const Offset(19, 12.5),
          radius: const Radius.circular(8.5), largeArc: true)
      ..arcToPoint(const Offset(18.869, 13.996),
          radius: const Radius.circular(8.6)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cap tips and returns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(10, 14);
    canvas.rotate(pulse * 0.12);
    canvas.translate(-10, -14);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
