import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SpeakerIcon extends DrawIconBase {
  const SpeakerIcon({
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
          const Rect.fromLTWH(4, 2, 16, 20), const Radius.circular(2))),
    Path()
      ..moveTo(12, 6)
      ..lineTo(12.01, 6),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 14), radius: 4)),
    Path()
      ..moveTo(12, 14)
      ..lineTo(12.01, 14),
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
    canvas.save();
    canvas.translate(12.0, 14.0);
    canvas.scale(1 + 0.18 * pulse);
    canvas.translate(-12.0, -14.0);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
