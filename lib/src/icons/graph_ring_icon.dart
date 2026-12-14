import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GraphRingIcon extends DrawIconBase {
  const GraphRingIcon({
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
      ..moveTo(17.006, 19.241)
      ..arcToPoint(const Offset(6.995, 19.241),
          radius: const Radius.circular(8)),
    Path()
      ..moveTo(19.919, 14.143)
      ..arcToPoint(const Offset(14.948, 5.56),
          radius: const Radius.circular(8), clockwise: false),
    Path()
      ..moveTo(4.081, 14.143)
      ..arcToPoint(const Offset(9.052, 5.56), radius: const Radius.circular(8)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(12, 5.001), radius: 3)),
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 17), radius: 3)),
    Path()..addOval(Rect.fromCircle(center: const Offset(5, 17), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Ring of nodes turns slightly';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(pulse * 0.12);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
