import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BookBookmarkIcon extends DrawIconBase {
  const BookBookmarkIcon({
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
      ..moveTo(10, 2)
      ..lineTo(10, 9.751)
      ..arcToPoint(const Offset(10.407, 9.946),
          radius: const Radius.circular(0.25), clockwise: false)
      ..lineTo(12.687, 8.112)
      ..arcToPoint(const Offset(13.314, 8.112),
          radius: const Radius.circular(0.5))
      ..lineTo(15.594, 9.946)
      ..arcToPoint(const Offset(16, 9.751),
          radius: const Radius.circular(0.25), clockwise: false)
      ..lineTo(16, 2),
    Path()
      ..moveTo(4, 19.5)
      ..lineTo(4, 4.5)
      ..arcToPoint(const Offset(6.5, 2), radius: const Radius.circular(2.5))
      ..lineTo(19, 2)
      ..arcToPoint(const Offset(20, 3), radius: const Radius.circular(1))
      ..lineTo(20, 21)
      ..arcToPoint(const Offset(19, 22), radius: const Radius.circular(1))
      ..lineTo(6.5, 22)
      ..arcToPoint(const Offset(6.5, 17), radius: const Radius.circular(1))
      ..lineTo(20, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Bookmark tugs down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(13, 2);
    final scale = 1 + pulse * 0.12;
    canvas.scale(scale);
    canvas.translate(-13, -2);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
