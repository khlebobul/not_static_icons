import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class OctagonPauseIcon extends DrawIconBase {
  const OctagonPauseIcon({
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
      ..moveTo(10, 15)
      ..lineTo(10, 9),
    Path()
      ..moveTo(14, 15)
      ..lineTo(14, 9),
    Path()
      ..moveTo(2.586, 16.726)
      ..arcToPoint(const Offset(2, 15.312), radius: const Radius.circular(2))
      ..lineTo(2, 8.688)
      ..arcToPoint(const Offset(2.586, 7.274), radius: const Radius.circular(2))
      ..lineTo(7.274, 2.586)
      ..arcToPoint(const Offset(8.688, 2), radius: const Radius.circular(2))
      ..lineTo(15.312, 2)
      ..arcToPoint(const Offset(16.726, 2.586),
          radius: const Radius.circular(2))
      ..lineTo(21.414, 7.274)
      ..arcToPoint(const Offset(22, 8.688), radius: const Radius.circular(2))
      ..lineTo(22, 15.312)
      ..arcToPoint(const Offset(21.414, 16.726),
          radius: const Radius.circular(2))
      ..lineTo(16.726, 21.414)
      ..arcToPoint(const Offset(15.312, 22), radius: const Radius.circular(2))
      ..lineTo(8.688, 22)
      ..arcToPoint(const Offset(7.274, 21.414),
          radius: const Radius.circular(2))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pause bars spread apart';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 + 0.6 * pulse, 1);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
