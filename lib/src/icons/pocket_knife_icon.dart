import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PocketKnifeIcon extends DrawIconBase {
  const PocketKnifeIcon({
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
      ..moveTo(3, 2)
      ..lineTo(3, 3)
      ..cubicTo(3, 4, 5, 4, 5, 5)
      ..cubicTo(5, 6, 3, 6, 3, 7)
      ..cubicTo(3, 8, 5, 8, 5, 9)
      ..cubicTo(5, 10, 3, 10, 3, 11)
      ..cubicTo(3, 12, 5, 12, 5, 13),
    Path()
      ..moveTo(18, 6)
      ..lineTo(18.01, 6),
    Path()
      ..moveTo(6, 18)
      ..lineTo(6.01, 18),
    Path()
      ..moveTo(20.83, 8.83)
      ..arcToPoint(const Offset(15.17, 3.17),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(3.17, 15.17)
      ..arcToPoint(const Offset(8.83, 20.83),
          radius: const Radius.circular(4), largeArc: true, clockwise: false)
      ..close(),
    Path()
      ..moveTo(18, 11.66)
      ..lineTo(18, 22)
      ..arcToPoint(const Offset(22, 18),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(22, 6),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Knife rocks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.05 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
