import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SliceIcon extends DrawIconBase {
  const SliceIcon({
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
      ..moveTo(11, 16.586)
      ..lineTo(11, 19)
      ..arcToPoint(const Offset(10, 20), radius: const Radius.circular(1))
      ..lineTo(2, 20)
      ..lineTo(18.37, 3.63)
      ..arcToPoint(const Offset(21.37, 6.63),
          radius: const Radius.circular(1), largeArc: true)
      ..lineTo(11.707, 16.293)
      ..arcToPoint(const Offset(10.293, 16.293),
          radius: const Radius.circular(1))
      ..lineTo(8, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slice rocks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(0.06 * wave);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
