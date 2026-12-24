import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class KeyboardMusicIcon extends DrawIconBase {
  const KeyboardMusicIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 4, 20, 16), const Radius.circular(2))),
    Path()
      ..moveTo(6, 8)
      ..lineTo(10, 8),
    Path()
      ..moveTo(14, 8)
      ..lineTo(14.01, 8),
    Path()
      ..moveTo(18, 8)
      ..lineTo(18.01, 8),
    Path()
      ..moveTo(2, 12)
      ..lineTo(22, 12),
    Path()
      ..moveTo(6, 12)
      ..lineTo(6, 16),
    Path()
      ..moveTo(10, 12)
      ..lineTo(10, 16),
    Path()
      ..moveTo(14, 12)
      ..lineTo(14, 16),
    Path()
      ..moveTo(18, 12)
      ..lineTo(18, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Alternating piano keys depress';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(6, 12);
    canvas.scale(1, 1 + 0.42 * pulse);
    canvas.translate(-6, -12);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(10, 12);
    canvas.scale(1, 1 - 0.36 * pulse);
    canvas.translate(-10, -12);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.restore();
  }
}
