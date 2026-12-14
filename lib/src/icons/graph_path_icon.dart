import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GraphPathIcon extends DrawIconBase {
  const GraphPathIcon({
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
      ..moveTo(10.628, 11.163)
      ..lineTo(14.372, 13.837),
    Path()
      ..moveTo(16.895, 13.21)
      ..lineTo(19.105, 8.79),
    Path()
      ..moveTo(5.163, 15.372)
      ..lineTo(7.837, 11.628),
    Path()..addOval(Rect.fromCircle(center: const Offset(16, 15), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(20, 7), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(4, 17), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 10), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Nodes pulse toward the center';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 - pulse * 0.1;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
  }
}
