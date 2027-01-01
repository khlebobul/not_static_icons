import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareLetterBIcon extends DrawIconBase {
  const SquareLetterBIcon({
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
      ..moveTo(9, 12)
      ..lineTo(13.846, 12)
      ..arcToPoint(const Offset(15.369, 12.586),
          radius: const Radius.circular(2.24))
      ..arcToPoint(const Offset(15.37, 15.414),
          radius: const Radius.circular(2))
      ..arcToPoint(const Offset(13.846, 16),
          radius: const Radius.circular(2.24))
      ..lineTo(9.5, 16)
      ..arcToPoint(const Offset(9, 15.5), radius: const Radius.circular(0.5))
      ..lineTo(9, 8.5)
      ..arcToPoint(const Offset(9.5, 8), radius: const Radius.circular(0.5))
      ..lineTo(13, 8)
      ..arcToPoint(const Offset(13, 12), radius: const Radius.circular(2)),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter B tilts';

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
