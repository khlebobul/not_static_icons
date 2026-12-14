import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CircleChevronsLeftIcon extends DrawIconBase {
  const CircleChevronsLeftIcon({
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
      ..moveTo(10, 9)
      ..lineTo(7, 12)
      ..lineTo(10, 15),
    Path()
      ..moveTo(16, 9)
      ..lineTo(13, 12)
      ..lineTo(16, 15),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow shapes slide left and return';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(-pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
