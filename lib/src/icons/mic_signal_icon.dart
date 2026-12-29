import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MicSignalIcon extends DrawIconBase {
  const MicSignalIcon({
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
      ..moveTo(12, 17)
      ..lineTo(12, 21),
    Path()
      ..moveTo(18, 11)
      ..arcToPoint(const Offset(15, 5.803),
          radius: const Radius.circular(6), clockwise: false),
    Path()
      ..moveTo(2, 11)
      ..arcToPoint(const Offset(7, 2.338), radius: const Radius.circular(10)),
    Path()
      ..moveTo(22, 11)
      ..arcToPoint(const Offset(17, 2.338),
          radius: const Radius.circular(10), clockwise: false),
    Path()
      ..moveTo(6, 11)
      ..arcToPoint(const Offset(9, 5.803), radius: const Radius.circular(6)),
    Path()
      ..moveTo(9, 21)
      ..lineTo(15, 21),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(10, 9, 4, 8), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription =>
      'Radio waves contract toward the microphone';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(12, 11);
    canvas.scale(1 - 0.19 * pulse);
    canvas.translate(-12, -11);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
