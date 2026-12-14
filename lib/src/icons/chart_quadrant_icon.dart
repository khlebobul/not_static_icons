import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ChartQuadrantIcon extends DrawIconBase {
  const ChartQuadrantIcon({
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
      ..moveTo(13, 3)
      ..lineTo(13, 21),
    Path()
      ..moveTo(3, 12)
      ..lineTo(21, 12),
    Path()
      ..moveTo(3, 3)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 21),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(17.5, 5.5), radius: 0.5)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(19.5, 16.5), radius: 0.5)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(7.5, 16.5), radius: 0.5)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(7.5, 7.5), radius: 0.5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Data points pulse across the axes';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(13, 12);
    final scale = 1 + pulse * 0.13;
    canvas.scale(scale);
    canvas.translate(-13, -12);
    canvas.drawPath(_paths[3], paint);
    paint.style = PaintingStyle.fill;
    canvas.drawPath(_paths[3], paint);
    paint.style = PaintingStyle.stroke;
    canvas.drawPath(_paths[4], paint);
    paint.style = PaintingStyle.fill;
    canvas.drawPath(_paths[4], paint);
    paint.style = PaintingStyle.stroke;
    canvas.drawPath(_paths[5], paint);
    paint.style = PaintingStyle.fill;
    canvas.drawPath(_paths[5], paint);
    paint.style = PaintingStyle.stroke;
    canvas.drawPath(_paths[6], paint);
    paint.style = PaintingStyle.fill;
    canvas.drawPath(_paths[6], paint);
    paint.style = PaintingStyle.stroke;
    canvas.restore();
  }
}
