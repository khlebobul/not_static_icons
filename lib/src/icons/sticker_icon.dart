import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StickerIcon extends DrawIconBase {
  const StickerIcon({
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
      ..moveTo(21, 9)
      ..arcToPoint(const Offset(20.294, 7.294),
          radius: const Radius.circular(2.4), clockwise: false)
      ..lineTo(16.706, 3.706)
      ..arcToPoint(const Offset(15, 3),
          radius: const Radius.circular(2.4), clockwise: false)
      ..lineTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 21)
      ..arcToPoint(const Offset(21, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(15, 3)
      ..lineTo(15, 8)
      ..arcToPoint(const Offset(16, 9),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(21, 9),
    Path()
      ..moveTo(8, 13)
      ..lineTo(8.01, 13),
    Path()
      ..moveTo(16, 13)
      ..lineTo(16.01, 13),
    Path()
      ..moveTo(10, 16)
      ..cubicTo(10, 16, 10.8, 17, 12, 17)
      ..cubicTo(13.3, 17, 14, 16, 14, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Eyes blink';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[4], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.9 * pulse));
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
  }
}
