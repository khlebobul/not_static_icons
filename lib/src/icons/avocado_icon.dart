import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class AvocadoIcon extends DrawIconBase {
  const AvocadoIcon({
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
      ..moveTo(13.465, 3.464)
      ..arcToPoint(const Offset(20.535, 3.464),
          radius: const Radius.circular(5))
      ..arcToPoint(const Offset(20.535, 10.536),
          radius: const Radius.circular(5))
      ..cubicTo(19.331, 11.739, 18.155, 13.426, 17.921, 15.113)
      ..arcToPoint(const Offset(8.886, 6.08),
          radius: const Radius.circular(8), largeArc: true)
      ..cubicTo(10.573, 5.845, 12.261, 4.67, 13.465, 3.465),
    Path()..addOval(Rect.fromCircle(center: const Offset(10, 14), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pit pulses in place';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(10, 14);
    final scale = 1 + pulse * 0.18;
    canvas.scale(scale);
    canvas.translate(-10, -14);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
