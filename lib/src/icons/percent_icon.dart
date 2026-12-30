import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PercentIcon extends DrawIconBase {
  const PercentIcon({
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
      ..moveTo(19, 5)
      ..lineTo(5, 19),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(6.5, 6.5), radius: 2.5)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(17.5, 17.5), radius: 2.5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Diagonal contracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
