import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PrinterIcon extends DrawIconBase {
  const PrinterIcon({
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
      ..moveTo(6, 18)
      ..lineTo(4, 18)
      ..arcToPoint(const Offset(2, 16), radius: const Radius.circular(2))
      ..lineTo(2, 11)
      ..arcToPoint(const Offset(4, 9), radius: const Radius.circular(2))
      ..lineTo(20, 9)
      ..arcToPoint(const Offset(22, 11), radius: const Radius.circular(2))
      ..lineTo(22, 16)
      ..arcToPoint(const Offset(20, 18), radius: const Radius.circular(2))
      ..lineTo(18, 18),
    Path()
      ..moveTo(6, 9)
      ..lineTo(6, 3)
      ..arcToPoint(const Offset(7, 2), radius: const Radius.circular(1))
      ..lineTo(17, 2)
      ..arcToPoint(const Offset(18, 3), radius: const Radius.circular(1))
      ..lineTo(18, 9),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(6, 14, 12, 8), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Page feeds into printer';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, -2 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
