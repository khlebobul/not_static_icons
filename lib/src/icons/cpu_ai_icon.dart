import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CpuAiIcon extends DrawIconBase {
  const CpuAiIcon({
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
      ..moveTo(12, 20)
      ..lineTo(12, 22),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 4),
    Path()
      ..moveTo(16, 9)
      ..lineTo(16, 15),
    Path()
      ..moveTo(17, 20)
      ..lineTo(17, 22),
    Path()
      ..moveTo(17, 2)
      ..lineTo(17, 4),
    Path()
      ..moveTo(2, 12)
      ..lineTo(4, 12),
    Path()
      ..moveTo(2, 17)
      ..lineTo(4, 17),
    Path()
      ..moveTo(2, 7)
      ..lineTo(4, 7),
    Path()
      ..moveTo(20, 12)
      ..lineTo(22, 12),
    Path()
      ..moveTo(20, 17)
      ..lineTo(22, 17),
    Path()
      ..moveTo(20, 7)
      ..lineTo(22, 7),
    Path()
      ..moveTo(7, 20)
      ..lineTo(7, 22),
    Path()
      ..moveTo(7, 2)
      ..lineTo(7, 4),
    Path()
      ..moveTo(8, 13)
      ..lineTo(12, 13),
    Path()
      ..moveTo(8, 15)
      ..lineTo(8, 11)
      ..arcToPoint(const Offset(12, 11), radius: const Radius.circular(2))
      ..lineTo(12, 15),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(4, 4, 16, 16), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'AI lettering pulses on the chip';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.drawPath(_paths[11], paint);
    canvas.drawPath(_paths[12], paint);
    canvas.drawPath(_paths[15], paint);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 + pulse * 0.14;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[13], paint);
    canvas.drawPath(_paths[14], paint);
    canvas.restore();
  }
}
