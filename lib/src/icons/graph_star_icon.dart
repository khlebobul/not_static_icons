import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GraphStarIcon extends DrawIconBase {
  const GraphStarIcon({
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
      ..moveTo(12.342, 9.316)
      ..lineTo(14.106, 5.789),
    Path()
      ..moveTo(12.59, 14.545)
      ..lineTo(14.94, 18.304),
    Path()
      ..moveTo(13.982, 12.332)
      ..lineTo(18.012, 12.779),
    Path()
      ..moveTo(5.414, 17.586)
      ..lineTo(8.88, 14.12),
    Path()
      ..moveTo(9.025, 9.742)
      ..lineTo(5.317, 5.505),
    Path()..addOval(Rect.fromCircle(center: const Offset(11, 12), radius: 3)),
    Path()..addOval(Rect.fromCircle(center: const Offset(15, 4), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(16, 20), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(20, 13), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(4, 19), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(4, 4), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Central node pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.save();
    canvas.translate(11, 12);
    final scale = 1 + pulse * 0.15;
    canvas.scale(scale);
    canvas.translate(-11, -12);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
