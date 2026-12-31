import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RulerIcon extends DrawIconBase {
  const RulerIcon({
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
      ..moveTo(21.3, 15.3)
      ..arcToPoint(const Offset(21.3, 18.7), radius: const Radius.circular(2.4))
      ..lineTo(18.7, 21.3)
      ..arcToPoint(const Offset(15.3, 21.3), radius: const Radius.circular(2.4))
      ..lineTo(2.7, 8.7)
      ..arcToPoint(const Offset(2.7, 5.3), radius: const Radius.circular(2.41))
      ..lineTo(5.3, 2.7)
      ..arcToPoint(const Offset(8.7, 2.7), radius: const Radius.circular(2.41))
      ..close(),
    Path()
      ..moveTo(14.5, 12.5)
      ..lineTo(16.5, 10.5),
    Path()
      ..moveTo(11.5, 9.5)
      ..lineTo(13.5, 7.5),
    Path()
      ..moveTo(8.5, 6.5)
      ..lineTo(10.5, 4.5),
    Path()
      ..moveTo(17.5, 15.5)
      ..lineTo(19.5, 13.5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Ruler tilts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.06 * wave.abs());
    canvas.rotate(0.09 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
