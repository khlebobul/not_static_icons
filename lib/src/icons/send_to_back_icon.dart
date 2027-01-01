import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SendToBackIcon extends DrawIconBase {
  const SendToBackIcon({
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
          const Rect.fromLTWH(14, 14, 8, 8), const Radius.circular(2))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 2, 8, 8), const Radius.circular(2))),
    Path()
      ..moveTo(7, 14)
      ..lineTo(7, 15)
      ..arcToPoint(const Offset(9, 17),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10, 17),
    Path()
      ..moveTo(14, 7)
      ..lineTo(15, 7)
      ..arcToPoint(const Offset(17, 9), radius: const Radius.circular(2))
      ..lineTo(17, 10),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Layers converge';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.16 * pulse);
    canvas.translate(-12.0, -12.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
