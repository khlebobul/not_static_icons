import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CirclePersonArmsSpreadIcon extends DrawIconBase {
  const CirclePersonArmsSpreadIcon({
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
      ..moveTo(15, 17)
      ..lineTo(12, 14),
    Path()
      ..moveTo(8, 10)
      ..cubicTo(8, 10, 10, 11, 12, 11)
      ..cubicTo(14, 11, 16, 10, 16, 10),
    Path()
      ..moveTo(9, 17)
      ..lineTo(12, 14)
      ..lineTo(12, 11),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 7), radius: .5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Figure stretches inside the ring';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 + pulse * 0.1;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    paint.style = PaintingStyle.fill;
    canvas.drawPath(_paths[4], paint);
    paint.style = PaintingStyle.stroke;
    canvas.restore();
  }
}
