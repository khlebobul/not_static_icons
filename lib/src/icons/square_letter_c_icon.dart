import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareLetterCIcon extends DrawIconBase {
  const SquareLetterCIcon({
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
      ..moveTo(15, 9.354)
      ..arcToPoint(const Offset(15, 14.646),
          radius: const Radius.circular(4), largeArc: true, clockwise: false),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter C tilts';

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
