import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MonitorSpeakerIcon extends DrawIconBase {
  const MonitorSpeakerIcon({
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
      ..moveTo(5.5, 20)
      ..lineTo(8, 20),
    Path()
      ..moveTo(17, 9)
      ..lineTo(17.01, 9),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(12, 4, 10, 16), const Radius.circular(2))),
    Path()
      ..moveTo(8, 6)
      ..lineTo(4, 6)
      ..arcToPoint(const Offset(2, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 14)
      ..arcToPoint(const Offset(4, 16),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 16),
    Path()..addOval(Rect.fromCircle(center: const Offset(17, 15), radius: 1)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Speaker cone pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(17, 15);
    canvas.scale(1 + 0.85 * pulse);
    canvas.translate(-17, -15);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
