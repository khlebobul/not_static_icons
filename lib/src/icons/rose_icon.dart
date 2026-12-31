import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RoseIcon extends DrawIconBase {
  const RoseIcon({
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
      ..moveTo(17, 10)
      ..lineTo(16, 10)
      ..arcToPoint(const Offset(20, 6),
          radius: const Radius.circular(4), largeArc: true)
      ..lineTo(20, 6.534),
    Path()
      ..moveTo(17, 6)
      ..lineTo(18, 6)
      ..arcToPoint(const Offset(19.42, 13.74), radius: const Radius.circular(4))
      ..lineTo(17.13, 14.61)
      ..arcToPoint(const Offset(11.791, 3.93), radius: const Radius.circular(6))
      ..lineTo(13.86, 2.62),
    Path()
      ..moveTo(4.5, 17)
      ..cubicTo(7.3, 16.5, 8.9, 17, 10, 17.8)
      ..cubicTo(11.1, 18.6, 11.8, 20, 12.3, 21.5)
      ..cubicTo(10.3, 21.9, 8.8, 21.9, 7.5, 21.2)
      ..cubicTo(6.3, 20.6, 5.2, 19.3, 4.5, 17),
    Path()
      ..moveTo(9.77, 12)
      ..cubicTo(4, 15, 2, 22, 2, 22),
    Path()..addOval(Rect.fromCircle(center: const Offset(17, 8), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Flower sways';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.08 * wave.abs());
    canvas.rotate(0.08 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
