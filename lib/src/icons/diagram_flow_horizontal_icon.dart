import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class DiagramFlowHorizontalIcon extends DrawIconBase {
  const DiagramFlowHorizontalIcon({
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
      ..moveTo(8, 12)
      ..lineTo(8.5, 12)
      ..arcToPoint(const Offset(12, 15.5), radius: const Radius.circular(3.5))
      ..arcToPoint(const Offset(15.5, 19),
          radius: const Radius.circular(3.5), clockwise: false)
      ..lineTo(16, 19),
    Path()
      ..moveTo(8.5, 12)
      ..arcToPoint(const Offset(12, 8.5),
          radius: const Radius.circular(3.5), clockwise: false)
      ..arcToPoint(const Offset(15.5, 5), radius: const Radius.circular(3.5))
      ..lineTo(16, 5),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(16, 16, 6, 6), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(16, 2, 6, 6), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 9, 6, 6), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Flow pulses outward from the junction';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(5, 12);
    final scale = 1 - pulse * 0.08;
    canvas.scale(scale);
    canvas.translate(-5, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
