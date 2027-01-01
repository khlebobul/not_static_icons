import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareLetterZIcon extends DrawIconBase {
  const SquareLetterZIcon({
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
      ..moveTo(9, 8)
      ..lineTo(14.501, 8)
      ..arcToPoint(const Offset(14.871, 8.836),
          radius: const Radius.circular(0.5))
      ..lineTo(9.13, 15.164)
      ..arcToPoint(const Offset(9.5, 16),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(15, 16),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter Z tilts';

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
