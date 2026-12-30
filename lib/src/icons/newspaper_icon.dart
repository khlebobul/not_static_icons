import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NewspaperIcon extends DrawIconBase {
  const NewspaperIcon({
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
      ..moveTo(15, 18)
      ..lineTo(10, 18),
    Path()
      ..moveTo(18, 14)
      ..lineTo(10, 14),
    Path()
      ..moveTo(4, 22)
      ..lineTo(20, 22)
      ..arcToPoint(const Offset(22, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 4)
      ..arcToPoint(const Offset(20, 2),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 2)
      ..arcToPoint(const Offset(6, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 20)
      ..arcToPoint(const Offset(2, 20), radius: const Radius.circular(2))
      ..lineTo(2, 11)
      ..arcToPoint(const Offset(4, 9), radius: const Radius.circular(2))
      ..lineTo(6, 9),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(10, 6, 8, 4), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Headlines slide right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(1.5 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
