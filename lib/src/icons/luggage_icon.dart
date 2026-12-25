import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LuggageIcon extends DrawIconBase {
  const LuggageIcon({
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
      ..moveTo(6, 20)
      ..arcToPoint(const Offset(4, 18), radius: const Radius.circular(2))
      ..lineTo(4, 8)
      ..arcToPoint(const Offset(6, 6), radius: const Radius.circular(2))
      ..lineTo(18, 6)
      ..arcToPoint(const Offset(20, 8), radius: const Radius.circular(2))
      ..lineTo(20, 18)
      ..arcToPoint(const Offset(18, 20), radius: const Radius.circular(2)),
    Path()
      ..moveTo(8, 18)
      ..lineTo(8, 4)
      ..arcToPoint(const Offset(10, 2), radius: const Radius.circular(2))
      ..lineTo(14, 2)
      ..arcToPoint(const Offset(16, 4), radius: const Radius.circular(2))
      ..lineTo(16, 18),
    Path()
      ..moveTo(10, 20)
      ..lineTo(14, 20),
    Path()..addOval(Rect.fromCircle(center: const Offset(16, 20), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(8, 20), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Suitcase rolls from side to side';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(2 * wave, 0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
