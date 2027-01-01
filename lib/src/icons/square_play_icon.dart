import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquarePlayIcon extends DrawIconBase {
  const SquarePlayIcon({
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
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
    Path()
      ..moveTo(9, 9.003)
      ..arcToPoint(const Offset(10.517, 8.144),
          radius: const Radius.circular(1))
      ..lineTo(15.514, 11.141)
      ..arcToPoint(const Offset(15.514, 12.859),
          radius: const Radius.circular(1))
      ..lineTo(10.517, 15.856)
      ..arcToPoint(const Offset(9, 14.996), radius: const Radius.circular(1))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Play button moves right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(2.0 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
