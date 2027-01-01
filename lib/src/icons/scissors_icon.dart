import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScissorsIcon extends DrawIconBase {
  const ScissorsIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(6, 6), radius: 3)),
    Path()
      ..moveTo(8.12, 8.12)
      ..lineTo(12, 12),
    Path()
      ..moveTo(20, 4)
      ..lineTo(8.12, 15.88),
    Path()..addOval(Rect.fromCircle(center: const Offset(6, 18), radius: 3)),
    Path()
      ..moveTo(14.8, 14.8)
      ..lineTo(20, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Scissors rock';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(0.08 * wave);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
