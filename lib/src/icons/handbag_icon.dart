import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HandbagIcon extends DrawIconBase {
  const HandbagIcon({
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
      ..moveTo(2.048, 18.566)
      ..arcToPoint(const Offset(4, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 21)
      ..arcToPoint(const Offset(21.952, 18.566),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19.952, 9.566)
      ..arcToPoint(const Offset(18, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 8)
      ..arcToPoint(const Offset(4.048, 9.566),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(8, 11)
      ..lineTo(8, 6)
      ..arcToPoint(const Offset(16, 6), radius: const Radius.circular(4))
      ..lineTo(16, 11),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Bag swings from its handle';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 4);
    canvas.rotate(.085 * wave);
    canvas.translate(-12, -4);
    canvas.translate(12, 12);
    canvas.scale(1 - .1 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
