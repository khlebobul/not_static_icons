import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScratchBlocksIcon extends DrawIconBase {
  const ScratchBlocksIcon({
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
      ..moveTo(19, 5)
      ..arcToPoint(const Offset(21, 7), radius: const Radius.circular(2))
      ..lineTo(21, 18)
      ..arcToPoint(const Offset(19, 20), radius: const Radius.circular(2))
      ..lineTo(13.414, 20)
      ..arcToPoint(const Offset(12.707, 20.293),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11.293, 21.707)
      ..arcToPoint(const Offset(10.586, 22), radius: const Radius.circular(1))
      ..lineTo(8.414, 22)
      ..arcToPoint(const Offset(7.707, 21.707),
          radius: const Radius.circular(1))
      ..lineTo(6.293, 20.293)
      ..arcToPoint(const Offset(5.586, 20),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(5, 20)
      ..arcToPoint(const Offset(3, 18), radius: const Radius.circular(2))
      ..lineTo(3, 5.286)
      ..cubicTo(3, 4.892, 3.11, 4.501, 3.36, 4.196)
      ..arcToPoint(const Offset(12.528, 4.063),
          radius: const Radius.circular(6))
      ..cubicTo(12.996, 4.6, 13.637, 5, 14.35, 5)
      ..close(),
    Path()
      ..moveTo(21, 12)
      ..lineTo(13.414, 12)
      ..arcToPoint(const Offset(12.707, 12.293),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11.293, 13.707)
      ..arcToPoint(const Offset(10.586, 14), radius: const Radius.circular(1))
      ..lineTo(8.414, 14)
      ..arcToPoint(const Offset(7.707, 13.707),
          radius: const Radius.circular(1))
      ..lineTo(6.293, 12.293)
      ..arcToPoint(const Offset(5.586, 12),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(3, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Block divider rises';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(0, -2.0 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
