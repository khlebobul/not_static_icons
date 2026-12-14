import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CircleChevronsUpIcon extends DrawIconBase {
  const CircleChevronsUpIcon({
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
      ..moveTo(15, 10)
      ..lineTo(12, 7)
      ..lineTo(9, 10),
    Path()
      ..moveTo(15, 16)
      ..lineTo(12, 13)
      ..lineTo(9, 16),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow shapes slide up and return';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
