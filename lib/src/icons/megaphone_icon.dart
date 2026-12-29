import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MegaphoneIcon extends DrawIconBase {
  const MegaphoneIcon({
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
      ..moveTo(11, 6)
      ..arcToPoint(const Offset(19.4, 3.2),
          radius: const Radius.circular(13), clockwise: false)
      ..arcToPoint(const Offset(21, 4), radius: const Radius.circular(1))
      ..lineTo(21, 16)
      ..arcToPoint(const Offset(19.4, 16.8), radius: const Radius.circular(1))
      ..arcToPoint(const Offset(11, 14),
          radius: const Radius.circular(13), clockwise: false)
      ..lineTo(5, 14)
      ..arcToPoint(const Offset(3, 12), radius: const Radius.circular(2))
      ..lineTo(3, 8)
      ..arcToPoint(const Offset(5, 6), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(6, 14)
      ..arcToPoint(const Offset(8.4, 21.2),
          radius: const Radius.circular(12), clockwise: false)
      ..arcToPoint(const Offset(11.6, 18.8),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(10, 14), radius: const Radius.circular(8)),
    Path()
      ..moveTo(8, 6)
      ..lineTo(8, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Megaphone contracts between calls';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(8, 0);
    canvas.scale(1 - 0.17 * pulse, 1);
    canvas.translate(-8, 0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
