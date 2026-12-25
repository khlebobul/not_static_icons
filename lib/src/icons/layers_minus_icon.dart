import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LayersMinusIcon extends DrawIconBase {
  const LayersMinusIcon({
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
      ..moveTo(12.83, 2.18)
      ..arcToPoint(const Offset(11.17, 2.18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2.6, 6.08)
      ..arcToPoint(const Offset(2.6, 7.91),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11.18, 11.82)
      ..arcToPoint(const Offset(12.01, 12),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(12.84, 11.82),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21.42, 7.92)
      ..arcToPoint(const Offset(21.42, 6.088),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(16, 17)
      ..lineTo(22, 17),
    Path()
      ..moveTo(2.003, 11.995)
      ..arcToPoint(const Offset(2.6, 12.91),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11.18, 16.82)
      ..arcToPoint(const Offset(12.01, 17),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(2.003, 16.995)
      ..arcToPoint(const Offset(2.6, 17.91),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11.18, 21.82)
      ..arcToPoint(const Offset(12.01, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(12.84, 21.82),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14.95, 20.86),
    Path()
      ..moveTo(22.018, 12.004)
      ..arcToPoint(const Offset(21.42, 12.92), radius: const Radius.circular(1))
      ..lineTo(21.243, 13),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Minus contracts beside the stack';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(19, 0);
    canvas.scale(1 - 0.56 * pulse, 1);
    canvas.translate(-19, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
