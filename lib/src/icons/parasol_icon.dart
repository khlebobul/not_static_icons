import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ParasolIcon extends DrawIconBase {
  const ParasolIcon({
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
      ..moveTo(12.5, 11.134)
      ..lineTo(18.196, 21),
    Path()
      ..moveTo(20.425, 5.299)
      ..arcToPoint(const Offset(3.484, 15.079),
          radius: const Radius.circular(10), clockwise: false)
      ..cubicTo(3.667, 15.642, 4.327, 15.853, 4.839, 15.557)
      ..lineTo(20.16, 6.711)
      ..cubicTo(20.672, 6.415, 20.82, 5.738, 20.424, 5.298),
    Path()
      ..moveTo(21, 21)
      ..lineTo(3, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Parasol sways';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(9, 21);
    canvas.rotate(0.035 * wave);
    canvas.translate(-9, -21);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
