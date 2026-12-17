import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HighlighterIcon extends DrawIconBase {
  const HighlighterIcon({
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
      ..moveTo(9, 11)
      ..lineTo(3, 17)
      ..lineTo(3, 20)
      ..lineTo(12, 20)
      ..lineTo(15, 17),
    Path()
      ..moveTo(22, 12)
      ..lineTo(17.4, 16.6)
      ..arcToPoint(const Offset(14.6, 16.6), radius: const Radius.circular(2))
      ..lineTo(9.4, 11.4)
      ..arcToPoint(const Offset(9.4, 8.6), radius: const Radius.circular(2))
      ..lineTo(14, 4),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Marker sweeps across the page';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(1.6 * wave, 0);
    canvas.translate(12, 12);
    canvas.scale(1 - .15 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
