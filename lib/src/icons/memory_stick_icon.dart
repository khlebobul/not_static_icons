import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MemoryStickIcon extends DrawIconBase {
  const MemoryStickIcon({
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
      ..moveTo(12, 12)
      ..lineTo(12, 10),
    Path()
      ..moveTo(12, 18)
      ..lineTo(12, 16),
    Path()
      ..moveTo(16, 12)
      ..lineTo(16, 10),
    Path()
      ..moveTo(16, 18)
      ..lineTo(16, 16),
    Path()
      ..moveTo(2, 11)
      ..lineTo(3.5, 11),
    Path()
      ..moveTo(20, 18)
      ..lineTo(20, 16),
    Path()
      ..moveTo(20.5, 11)
      ..lineTo(22, 11),
    Path()
      ..moveTo(4, 18)
      ..lineTo(4, 16),
    Path()
      ..moveTo(8, 12)
      ..lineTo(8, 10),
    Path()
      ..moveTo(8, 18)
      ..lineTo(8, 16),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 6, 20, 10), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Contact pins retract';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.save();
    canvas.translate(0, 16);
    canvas.scale(1, 1 - 0.72 * pulse);
    canvas.translate(0, -16);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.restore();
  }
}
