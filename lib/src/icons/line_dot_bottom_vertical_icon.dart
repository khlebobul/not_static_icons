import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LineDotBottomVerticalIcon extends DrawIconBase {
  const LineDotBottomVerticalIcon({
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
      ..moveTo(12, 3)
      ..lineTo(12, 15),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 18), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Endpoint slides along the line';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 3);
    canvas.scale(1, 1 - 0.25 * pulse);
    canvas.translate(0, -3);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, -3 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
