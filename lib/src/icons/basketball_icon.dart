import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BasketballIcon extends DrawIconBase {
  const BasketballIcon({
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
      ..moveTo(19, 4.9)
      ..lineTo(5, 19.1),
    Path()
      ..moveTo(2, 12)
      ..arcToPoint(const Offset(12, 2),
          radius: const Radius.circular(10), clockwise: false),
    Path()
      ..moveTo(22, 12)
      ..arcToPoint(const Offset(12, 22),
          radius: const Radius.circular(10), clockwise: false),
    Path()
      ..moveTo(5, 4.9)
      ..lineTo(19, 19.1),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription =>
      'Basketball spins and compresses on the bounce';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 22);
    canvas.scale(1, 1 - .16 * pulse);
    canvas.translate(-12, -22);
    canvas.translate(12, 12);
    canvas.rotate(1.2 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
