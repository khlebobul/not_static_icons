import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CirclesSmallIcon extends DrawIconBase {
  const CirclesSmallIcon({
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
      ..moveTo(13.563, 18.896)
      ..arcToPoint(const Offset(5.104, 10.437),
          radius: const Radius.circular(6), largeArc: true),
    Path()..addOval(Rect.fromCircle(center: const Offset(15, 9), radius: 6)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Front circle slides over the back circle';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(-2 * pulse, 2 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
