import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RibbonIcon extends DrawIconBase {
  const RibbonIcon({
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
      ..moveTo(12, 11.22)
      ..cubicTo(11, 9.997, 10, 9, 10, 8)
      ..arcToPoint(const Offset(14, 8), radius: const Radius.circular(2))
      ..cubicTo(14, 9, 13.002, 10.002, 11.99, 11.22),
    Path()
      ..moveTo(12, 18)
      ..lineTo(14.57, 14.5),
    Path()
      ..moveTo(6.243, 9.016)
      ..arcToPoint(const Offset(17.75, 9.007),
          radius: const Radius.circular(7)),
    Path()
      ..moveTo(9.35, 14.53)
      ..lineTo(12, 11.22),
    Path()
      ..moveTo(9.35, 14.53)
      ..cubicTo(7.728, 12.246, 6, 10.221, 6, 7)
      ..arcToPoint(const Offset(18, 7), radius: const Radius.elliptical(6, 5))
      ..cubicTo(17.995, 10.22, 16.222, 12.235, 14.57, 14.5)
      ..lineTo(18.127, 19.027)
      ..arcToPoint(const Offset(17.924, 20.457),
          radius: const Radius.circular(1))
      ..lineTo(16.03, 21.817)
      ..arcToPoint(const Offset(14.646, 21.602),
          radius: const Radius.circular(1))
      ..lineTo(12, 18)
      ..lineTo(9.321, 21.593)
      ..arcToPoint(const Offset(7.931, 21.806),
          radius: const Radius.circular(1))
      ..lineTo(6.066, 20.453)
      ..arcToPoint(const Offset(5.863, 19.031),
          radius: const Radius.circular(1))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Ribbon sways';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.09 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
