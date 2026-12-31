import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RadiationIcon extends DrawIconBase {
  const RadiationIcon({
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
      ..lineTo(12.01, 12),
    Path()
      ..moveTo(14, 15.464)
      ..arcToPoint(const Offset(10, 15.464), radius: const Radius.circular(4))
      ..lineTo(7.528, 19.746)
      ..arcToPoint(const Offset(7.993, 21.162),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(16.007, 21.162),
          radius: const Radius.circular(10), clockwise: false)
      ..arcToPoint(const Offset(16.472, 19.746),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(16, 12)
      ..arcToPoint(const Offset(14, 8.536),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(16.472, 4.254)
      ..arcToPoint(const Offset(17.932, 3.949),
          radius: const Radius.circular(1))
      ..arcToPoint(const Offset(21.938, 10.889),
          radius: const Radius.circular(10))
      ..arcToPoint(const Offset(21, 12), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(8, 12)
      ..arcToPoint(const Offset(10, 8.536), radius: const Radius.circular(4))
      ..lineTo(7.528, 4.254)
      ..arcToPoint(const Offset(6.068, 3.949),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(2.062, 10.889),
          radius: const Radius.circular(10), clockwise: false)
      ..arcToPoint(const Offset(3, 12),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Warning blades spin';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(1.9 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
