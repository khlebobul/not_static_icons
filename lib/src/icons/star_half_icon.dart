import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StarHalfIcon extends DrawIconBase {
  const StarHalfIcon({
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
      ..moveTo(12, 18.338)
      ..arcToPoint(const Offset(11.013, 18.582),
          radius: const Radius.circular(2.1), clockwise: false)
      ..lineTo(6.396, 21.01)
      ..arcToPoint(const Offset(5.626, 20.45),
          radius: const Radius.circular(0.53))
      ..lineTo(6.507, 15.311)
      ..arcToPoint(const Offset(5.896, 13.432),
          radius: const Radius.circular(2.12), clockwise: false)
      ..lineTo(2.16, 9.795)
      ..arcToPoint(const Offset(2.454, 8.889),
          radius: const Radius.circular(0.53))
      ..lineTo(7.619, 8.134)
      ..arcToPoint(const Offset(9.216, 6.974),
          radius: const Radius.circular(2.12), clockwise: false)
      ..lineTo(11.525, 2.295)
      ..arcToPoint(const Offset(12, 2), radius: const Radius.circular(0.53)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Star narrows';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.32 * pulse, 1);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
