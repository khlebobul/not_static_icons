import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class QrCodeIcon extends DrawIconBase {
  const QrCodeIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 5, 5), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(16, 3, 5, 5), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 16, 5, 5), const Radius.circular(1))),
    Path()
      ..moveTo(21, 16)
      ..lineTo(18, 16)
      ..arcToPoint(const Offset(16, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16, 21),
    Path()
      ..moveTo(21, 21)
      ..lineTo(21, 21.01),
    Path()
      ..moveTo(12, 7)
      ..lineTo(12, 10)
      ..arcToPoint(const Offset(10, 12), radius: const Radius.circular(2))
      ..lineTo(7, 12),
    Path()
      ..moveTo(3, 12)
      ..lineTo(3.01, 12),
    Path()
      ..moveTo(12, 3)
      ..lineTo(12.01, 3),
    Path()
      ..moveTo(12, 16)
      ..lineTo(12, 16.01),
    Path()
      ..moveTo(16, 12)
      ..lineTo(17, 12),
    Path()
      ..moveTo(21, 12)
      ..lineTo(21, 12.01),
    Path()
      ..moveTo(12, 21)
      ..lineTo(12, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Code modules blink';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.75 * pulse));
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.drawPath(_paths[11], paint);
  }
}
