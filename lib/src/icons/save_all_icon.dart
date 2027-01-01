import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SaveAllIcon extends DrawIconBase {
  const SaveAllIcon({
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
      ..lineTo(10, 5)
      ..arcToPoint(const Offset(11, 6),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16, 6),
    Path()
      ..moveTo(18, 18)
      ..lineTo(18, 12)
      ..arcToPoint(const Offset(17, 11),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11, 11)
      ..arcToPoint(const Offset(10, 12),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(10, 18),
    Path()
      ..moveTo(18, 22)
      ..lineTo(4, 22)
      ..arcToPoint(const Offset(2, 20), radius: const Radius.circular(2))
      ..lineTo(2, 6),
    Path()
      ..moveTo(8, 18)
      ..arcToPoint(const Offset(6, 16), radius: const Radius.circular(2))
      ..lineTo(6, 4)
      ..arcToPoint(const Offset(8, 2), radius: const Radius.circular(2))
      ..lineTo(17.172, 2)
      ..arcToPoint(const Offset(18.586, 2.586),
          radius: const Radius.circular(2))
      ..lineTo(21.414, 5.414)
      ..arcToPoint(const Offset(22, 6.828), radius: const Radius.circular(2))
      ..lineTo(22, 16)
      ..arcToPoint(const Offset(19.99, 18), radius: const Radius.circular(2))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Disks compress together';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.14 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
