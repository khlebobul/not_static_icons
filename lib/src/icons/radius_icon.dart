import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RadiusIcon extends DrawIconBase {
  const RadiusIcon({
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
      ..moveTo(20.34, 17.52)
      ..arcToPoint(const Offset(17.52, 20.34),
          radius: const Radius.circular(10), largeArc: true, clockwise: false),
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 19), radius: 2)),
    Path()
      ..moveTo(13.41, 13.41)
      ..lineTo(17.59, 17.59),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Radius swings around the center';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.12 * pulse);
    canvas.rotate(0.36 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
