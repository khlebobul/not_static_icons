import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareLetterNIcon extends DrawIconBase {
  const SquareLetterNIcon({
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
      ..moveTo(9, 16)
      ..lineTo(9, 8.576)
      ..arcToPoint(const Offset(9.937, 8.333),
          radius: const Radius.circular(0.496))
      ..lineTo(14.063, 15.763)
      ..arcToPoint(const Offset(15, 15.52),
          radius: const Radius.circular(0.496), clockwise: false)
      ..lineTo(15, 8),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter N tilts';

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
