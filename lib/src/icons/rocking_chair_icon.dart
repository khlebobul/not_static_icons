import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RockingChairIcon extends DrawIconBase {
  const RockingChairIcon({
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
      ..moveTo(15, 13)
      ..lineTo(18.708, 20.416),
    Path()
      ..moveTo(3, 19)
      ..arcToPoint(const Offset(21, 19),
          radius: const Radius.circular(15), clockwise: false),
    Path()
      ..moveTo(3, 2)
      ..lineTo(6.21, 11.633)
      ..arcToPoint(const Offset(8.109, 13),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 13),
    Path()
      ..moveTo(9, 13)
      ..lineTo(5.292, 20.416),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Chair rocks back and forth';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.06 * wave.abs());
    canvas.rotate(0.095 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
