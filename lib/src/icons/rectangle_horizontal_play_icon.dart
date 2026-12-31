import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RectangleHorizontalPlayIcon extends DrawIconBase {
  const RectangleHorizontalPlayIcon({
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
      ..moveTo(15.033, 11.44)
      ..arcToPoint(const Offset(15.033, 12.56),
          radius: const Radius.circular(0.65))
      ..lineTo(10.968, 14.912)
      ..arcToPoint(const Offset(10, 14.352),
          radius: const Radius.circular(0.65))
      ..lineTo(10, 9.648)
      ..arcToPoint(const Offset(10.967, 9.088),
          radius: const Radius.circular(0.65))
      ..close(),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 5, 20, 14), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Play button nudges right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(2 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
