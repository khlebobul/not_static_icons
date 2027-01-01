import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareLetterEIcon extends DrawIconBase {
  const SquareLetterEIcon({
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
      ..moveTo(15, 8)
      ..lineTo(9.5, 8)
      ..arcToPoint(const Offset(9, 8.5),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(9, 15.5)
      ..arcToPoint(const Offset(9.5, 16),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(15, 16),
    Path()
      ..moveTo(9, 12)
      ..lineTo(13, 12),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter E tilts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 12);
    canvas.skew(-0.19 * pulse, 0);
    canvas.translate(0, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
