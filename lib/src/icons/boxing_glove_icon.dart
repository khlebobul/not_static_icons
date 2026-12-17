import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BoxingGloveIcon extends DrawIconBase {
  const BoxingGloveIcon({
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
      ..moveTo(12, 17)
      ..lineTo(15, 17),
    Path()
      ..moveTo(5, 7)
      ..arcToPoint(const Offset(3, 9),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 11.5)
      ..arcToPoint(const Offset(7.1, 16.82),
          radius: const Radius.circular(5.5), clockwise: false)
      ..cubicTo(7.601, 16.952, 8, 17.374, 8, 17.892)
      ..lineTo(8, 20)
      ..arcToPoint(const Offset(10, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 22)
      ..arcToPoint(const Offset(19, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 18)
      ..arcToPoint(const Offset(19.293, 17.293),
          radius: const Radius.circular(1))
      ..cubicTo(20.293, 16.293, 21, 14, 21, 12)
      ..lineTo(21, 7)
      ..arcToPoint(const Offset(16, 2),
          radius: const Radius.circular(5), clockwise: false)
      ..lineTo(12, 2)
      ..arcToPoint(const Offset(7, 7),
          radius: const Radius.circular(5), clockwise: false)
      ..close(),
    Path()
      ..moveTo(7, 7)
      ..lineTo(7, 11),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Glove pulls back before a jab';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 22);
    canvas.scale(1 - .12 * pulse, 1 - .23 * pulse);
    canvas.translate(-12, -22);
    canvas.translate(12, 12);
    canvas.rotate(-.1 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
