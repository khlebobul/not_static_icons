import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class OrigamiIcon extends DrawIconBase {
  const OrigamiIcon({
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
      ..moveTo(12, 12)
      ..lineTo(12, 4)
      ..arcToPoint(const Offset(13, 3), radius: const Radius.circular(1))
      ..lineTo(19.297, 3)
      ..arcToPoint(const Offset(19.948, 4.759),
          radius: const Radius.circular(1))
      ..lineTo(15.252, 8.784),
    Path()
      ..moveTo(12, 21)
      ..lineTo(4.586, 13.586)
      ..arcToPoint(const Offset(4, 12.172), radius: const Radius.circular(2))
      ..lineTo(4, 6.415)
      ..arcToPoint(const Offset(5.707, 5.708),
          radius: const Radius.circular(1.002))
      ..lineTo(20, 20.009),
    Path()
      ..moveTo(12.214, 3.381)
      ..lineTo(20.628, 18.347)
      ..arcToPoint(const Offset(20.461, 19.546),
          radius: const Radius.circular(1))
      ..lineTo(19.293, 20.709)
      ..arcToPoint(const Offset(18.587, 21), radius: const Radius.circular(1))
      ..lineTo(6.351, 21)
      ..arcToPoint(const Offset(5.726, 20.781),
          radius: const Radius.circular(1))
      ..lineTo(3.25, 18.8)
      ..arcToPoint(const Offset(3.881, 17.019),
          radius: const Radius.circular(1))
      ..lineTo(8.046, 17.046),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Paper tilts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(-0.09 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
