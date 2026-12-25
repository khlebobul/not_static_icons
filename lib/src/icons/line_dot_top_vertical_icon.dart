import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LineDotTopVerticalIcon extends DrawIconBase {
  const LineDotTopVerticalIcon({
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
      ..moveTo(12, 9)
      ..lineTo(12, 21),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 6), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Endpoint slides along the line';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 21);
    canvas.scale(1, 1 - 0.25 * pulse);
    canvas.translate(0, -21);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, 3 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
