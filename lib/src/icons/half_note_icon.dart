import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HalfNoteIcon extends DrawIconBase {
  const HalfNoteIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 18), radius: 4)),
    Path()
      ..moveTo(16, 18)
      ..lineTo(16, 2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Note rocks on the beat';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 18);
    canvas.rotate(.19 * wave);
    canvas.translate(-12, -18);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
