import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareLetterMIcon extends DrawIconBase {
  const SquareLetterMIcon({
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
      ..moveTo(8, 16.001)
      ..lineTo(8, 8.501)
      ..arcToPoint(const Offset(8.9, 8.201), radius: const Radius.circular(0.5))
      ..lineTo(11.6, 11.8)
      ..arcToPoint(const Offset(12.4, 11.8),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(15.1, 8.2)
      ..arcToPoint(const Offset(16, 8.5), radius: const Radius.circular(0.5))
      ..lineTo(16, 16.001),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter M tilts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, 12);
    canvas.skew(-0.19 * pulse, 0);
    canvas.translate(0, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
