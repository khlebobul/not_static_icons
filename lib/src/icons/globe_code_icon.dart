import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GlobeCodeIcon extends DrawIconBase {
  const GlobeCodeIcon({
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
      ..moveTo(15.5, 10)
      ..lineTo(13, 7.5)
      ..lineTo(15.5, 5),
    Path()
      ..moveTo(15.861, 14)
      ..arcToPoint(const Offset(12, 22), radius: const Radius.circular(14.5))
      ..arcToPoint(const Offset(12, 2), radius: const Radius.circular(14.48))
      ..arcToPoint(const Offset(21.888, 13.5),
          radius: const Radius.circular(10), largeArc: true, clockwise: false),
    Path()
      ..moveTo(19.5, 5)
      ..lineTo(22, 7.5)
      ..lineTo(19.5, 10),
    Path()
      ..moveTo(2, 12)
      ..lineTo(10.5, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Code brackets spread apart';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(pulse * -0.6, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(pulse * 0.6, 0);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
