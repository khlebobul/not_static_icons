import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HotelIcon extends DrawIconBase {
  const HotelIcon({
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
      ..moveTo(10, 22)
      ..lineTo(10, 15.43),
    Path()
      ..moveTo(12, 11)
      ..lineTo(12.01, 11),
    Path()
      ..moveTo(12, 7)
      ..lineTo(12.01, 7),
    Path()
      ..moveTo(14, 15.43)
      ..lineTo(14, 22),
    Path()
      ..moveTo(15, 16)
      ..arcToPoint(const Offset(9, 16),
          radius: const Radius.circular(5), clockwise: false),
    Path()
      ..moveTo(16, 11)
      ..lineTo(16.01, 11),
    Path()
      ..moveTo(16, 7)
      ..lineTo(16.01, 7),
    Path()
      ..moveTo(8, 11)
      ..lineTo(8.01, 11),
    Path()
      ..moveTo(8, 7)
      ..lineTo(8.01, 7),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(4, 2, 16, 20), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Windows light up in alternating rows';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    final color = paint.color;
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[9], paint);
    paint.color = color.withValues(alpha: color.a * (1 - .8 * pulse));
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[7], paint);
    paint.color =
        color.withValues(alpha: color.a * (1 - .7 * (1 + wave) / 2 * pulse));
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[8], paint);
  }
}
