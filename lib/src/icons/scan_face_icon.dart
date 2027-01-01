import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScanFaceIcon extends DrawIconBase {
  const ScanFaceIcon({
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
      ..moveTo(3, 7)
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(7, 3),
    Path()
      ..moveTo(17, 3)
      ..lineTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2))
      ..lineTo(21, 7),
    Path()
      ..moveTo(21, 17)
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(17, 21),
    Path()
      ..moveTo(7, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 17),
    Path()
      ..moveTo(8, 14)
      ..cubicTo(8, 14, 9.5, 16, 12, 16)
      ..cubicTo(14.5, 16, 16, 14, 16, 14),
    Path()
      ..moveTo(9, 9)
      ..lineTo(9.01, 9),
    Path()
      ..moveTo(15, 9)
      ..lineTo(15.01, 9),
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
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.9 * pulse));
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
  }
}
