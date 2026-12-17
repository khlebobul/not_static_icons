import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HdIcon extends DrawIconBase {
  const HdIcon({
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
      ..moveTo(10, 12)
      ..lineTo(6, 12),
    Path()
      ..moveTo(10, 15)
      ..lineTo(10, 9),
    Path()
      ..moveTo(14, 14.5)
      ..arcToPoint(const Offset(14.5, 15),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(15.5, 15)
      ..arcToPoint(const Offset(18, 12.5),
          radius: const Radius.circular(2.5), clockwise: false)
      ..lineTo(18, 11.5)
      ..arcToPoint(const Offset(15.5, 9),
          radius: const Radius.circular(2.5), clockwise: false)
      ..lineTo(14.5, 9)
      ..arcToPoint(const Offset(14, 9.5),
          radius: const Radius.circular(0.5), clockwise: false)
      ..close(),
    Path()
      ..moveTo(6, 15)
      ..lineTo(6, 9),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 5, 20, 14), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'HD lettering expands inside the screen';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 + 0.23 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
