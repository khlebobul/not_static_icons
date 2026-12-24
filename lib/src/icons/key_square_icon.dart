import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class KeySquareIcon extends DrawIconBase {
  const KeySquareIcon({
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
      ..moveTo(12.4, 2.7)
      ..arcToPoint(const Offset(15.8, 2.7), radius: const Radius.circular(2.5))
      ..lineTo(21.3, 8.2)
      ..arcToPoint(const Offset(21.3, 11.6), radius: const Radius.circular(2.5))
      ..lineTo(17.6, 15.3)
      ..arcToPoint(const Offset(14.2, 15.3), radius: const Radius.circular(2.5))
      ..lineTo(8.7, 9.8)
      ..arcToPoint(const Offset(8.7, 6.4), radius: const Radius.circular(2.5))
      ..close(),
    Path()
      ..moveTo(14, 7)
      ..lineTo(17, 10),
    Path()
      ..moveTo(9.4, 10.6)
      ..lineTo(2.586, 17.414)
      ..arcToPoint(const Offset(2, 18.828),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 21)
      ..arcToPoint(const Offset(3, 22),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6, 22)
      ..arcToPoint(const Offset(7, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(7, 20)
      ..arcToPoint(const Offset(8, 19), radius: const Radius.circular(1))
      ..lineTo(9, 19)
      ..arcToPoint(const Offset(10, 18),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(10, 17)
      ..arcToPoint(const Offset(11, 16), radius: const Radius.circular(1))
      ..lineTo(11.172, 16)
      ..arcToPoint(const Offset(12.586, 15.414),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(13.4, 14.6),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Key turns gently in the lock';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.1 * pulse);
    canvas.rotate(0.12 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
