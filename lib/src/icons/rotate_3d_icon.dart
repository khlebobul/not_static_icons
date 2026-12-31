import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Rotate3DIcon extends DrawIconBase {
  const Rotate3DIcon({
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
      ..moveTo(15.194, 13.707)
      ..lineTo(19.008, 15.567)
      ..lineTo(17.148, 19.381),
    Path()
      ..moveTo(16.472, 7.528)
      ..arcToPoint(const Offset(13, 21.798),
          radius: const Radius.elliptical(5, 10),
          largeArc: true,
          clockwise: false),
    Path()
      ..moveTo(21.798, 11)
      ..arcToPoint(const Offset(19, 15.57),
          radius: const Radius.elliptical(10, 5),
          largeArc: true,
          clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Axes rotate';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.7 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
