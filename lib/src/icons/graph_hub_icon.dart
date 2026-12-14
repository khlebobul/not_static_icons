import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GraphHubIcon extends DrawIconBase {
  const GraphHubIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 7), radius: 4)),
    Path()..addOval(Rect.fromCircle(center: const Offset(4, 19), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 19), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(20, 19), radius: 2)),
    Path()
      ..moveTo(8, 7)
      ..arcToPoint(const Offset(4, 11),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(4, 17),
    Path()
      ..moveTo(12, 11)
      ..lineTo(12, 17),
    Path()
      ..moveTo(16, 7)
      ..arcToPoint(const Offset(20, 11), radius: const Radius.circular(4))
      ..lineTo(20, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hub node pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(12, 7);
    final scale = 1 + pulse * 0.13;
    canvas.scale(scale);
    canvas.translate(-12, -7);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
