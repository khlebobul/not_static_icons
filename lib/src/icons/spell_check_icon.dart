import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SpellCheckIcon extends DrawIconBase {
  const SpellCheckIcon({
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
      ..moveTo(20, 15)
      ..lineTo(14.5, 20.5)
      ..lineTo(12, 18),
    Path()
      ..moveTo(4, 16)
      ..lineTo(10, 4)
      ..lineTo(15.115, 14.23),
    Path()
      ..moveTo(6, 12)
      ..lineTo(14, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Check mark rises';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -1.5 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
