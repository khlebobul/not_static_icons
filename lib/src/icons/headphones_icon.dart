import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HeadphonesIcon extends DrawIconBase {
  const HeadphonesIcon({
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
      ..moveTo(3, 14)
      ..lineTo(6, 14)
      ..arcToPoint(const Offset(8, 16), radius: const Radius.circular(2))
      ..lineTo(8, 19)
      ..arcToPoint(const Offset(6, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 12)
      ..arcToPoint(const Offset(21, 12), radius: const Radius.circular(9))
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(18, 21)
      ..arcToPoint(const Offset(16, 19), radius: const Radius.circular(2))
      ..lineTo(16, 16)
      ..arcToPoint(const Offset(18, 14), radius: const Radius.circular(2))
      ..lineTo(21, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Ear cups squeeze to the beat';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 6);
    canvas.scale(1 - .16 * pulse, 1 + .06 * pulse);
    canvas.translate(-12, -6);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
